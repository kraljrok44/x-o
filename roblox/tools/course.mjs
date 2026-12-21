// Course geometry (shared by the check and the Luau test data generator).
// Course coordinates are in studs; the shared simulation works in Source units (1 unit = K studs).
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { makeBrush } from '../../surf/shared/brush.js';

const here = path.dirname(fileURLToPath(import.meta.url));
export const C = JSON.parse(fs.readFileSync(path.join(here, 'course.json'), 'utf8'));
export const K = 0.075;
const u = (s) => s / K;
const toSim = (p) => [u(p[0]), -u(p[2]), u(p[1])]; // Roblox (x, y, z) -> sim (x, -z, y)

const FACES = [[0, 1, 3, 2], [4, 6, 7, 5], [0, 4, 5, 1], [2, 3, 7, 6], [0, 2, 6, 4], [1, 5, 7, 3]];
function brushFrom(pts, mat) { return makeBrush(pts.map(toSim), FACES, mat); }
export function slabCorners(s) {
  const t = C.tiltDeg * Math.PI / 180, W = C.slopeWidth;
  const hz = s.dir * W * Math.cos(t), hy = -W * Math.sin(t); // from the high edge to the low edge (z, y)
  const n = [Math.cos(t), s.dir * Math.sin(t)];              // normal (y, z)
  const pts = [];
  for (const x of [s.x0, s.x0 + C.length]) for (const edge of [0, 1]) for (const back of [0, 1]) {
    pts.push([x, s.topY + hy * edge - n[0] * C.thick * back, s.zHigh + hz * edge - n[1] * C.thick * back]);
  }
  // order: x0e0b0, x0e0b1, x0e1b0, x0e1b1, x1...  -> map to the cube layout used by FACES (x, y-ish, z-ish)
  return [pts[0], pts[1], pts[2], pts[3], pts[4], pts[5], pts[6], pts[7]];
}
export function buildWorld() {
  const P = C.platform, brushes = [];
  const bx = (x0, x1, y0, y1, z0, z1) => {
    const v = []; for (const x of [x0, x1]) for (const y of [y0, y1]) for (const z of [z0, z1]) v.push([x, y, z]);
    return brushFrom(v, 'platform');
  };
  brushes.push(bx(P.x0, P.x1, P.top - 4, P.top, P.z0, P.z1));
  for (const s of C.sections) brushes.push(brushFrom(slabCorners(s), 'ramp'));
  const F = C.finish; brushes.push(bx(F.x0, F.x1, F.top - 4, F.top, F.z0, F.z1));
  return brushes;
}

export const toSimPoint = toSim;
export const unitsOf = u;
