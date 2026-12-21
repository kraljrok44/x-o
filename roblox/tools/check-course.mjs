// Verifies the Roblox course with the game's own movement code: a simple surf bot must reach the finish.
import { CollisionWorld } from '../../surf/shared/collision.js';
import { createPlayerState, stepPlayer } from '../../surf/shared/sim.js';
import { buildWorld, C, K, toSimPoint as toSim, unitsOf as u } from './course.mjs';

// ---- bot: face +X, strafe into the slope the player is over
const world = new CollisionWorld(buildWorld());
const map = { stages: [{ spawn: { pos: [0, 0, 0], yaw: 0 } }], triggers: [], killZ: -u(60) };
const ps = createPlayerState(map);
const sp = toSim(C.spawn); ps.pos = { x: sp[0], y: sp[1], z: sp[2] - 0 };
ps.pos.z = sp[2] - 0; ps.yaw = 0;
console.log('cols: t  X  Y(up)  Z(right)  speed  mode  side');
let t = 0, finished = false, maxV = 0, log = [];
const secAt = (x) => C.sections.find((s) => x >= u(s.x0) - u(40) && x <= u(s.x0 + C.length) + u(C.gap || 36));
for (; t < 12000 && !finished; t++) {
  const xs = ps.pos.x * K;
  const s = C.sections.slice().reverse().find((q) => xs >= q.x0 - 10);
  const onP = ps.onGround && xs < 0;
  const speed = Math.hypot(ps.vel.x, ps.vel.y);
  const heading = speed > 60 ? Math.atan2(ps.vel.y, ps.vel.x) : 0;
  // simulation: right = -Y_sim = +Z_roblox. The slope with dir=+1 faces +Z, so strafe left (-1) to press into it.
  const zr = ps.pos.z * -K, vzr = -ps.vel.y;           // Roblox Z (right) and its velocity
  let side = 0;
  if (s) { const v = vzr * s.dir, want = Math.max(-8, Math.min(30, (s.zTarget - zr) * s.dir * 1.5)); side = v > want ? -s.dir : 0; }
  if (onP) side = 0;
  const cmd = { fwd: onP ? 1 : 0, side, buttons: 0, yaw: 0, pitch: 0 };
  stepPlayer(ps, cmd, { world, map }, []);
  maxV = Math.max(maxV, speed);
  if (t % 50 === 0) log.push([t / 100, +(ps.pos.x * K).toFixed(0), +(ps.pos.z * K).toFixed(0), +(-ps.pos.y * K).toFixed(0), +(speed * K).toFixed(0), ps.mode, side]);
  if (ps.pos.x * K > C.finish.x0 && ps.pos.z * K < C.finish.top + 2) finished = true;
  if (ps.pos.z * K < C.finish.top - 40) break; // fell below the course
}
const fin = { t: t / 100, x: +(ps.pos.x * K).toFixed(0), y: +(ps.pos.z * K).toFixed(0), z: +(-ps.pos.y * K).toFixed(0), speed: +(Math.hypot(ps.vel.x, ps.vel.y) * K).toFixed(0), maxV: +(maxV * K).toFixed(0), finished };
console.log(JSON.stringify(fin));
if (process.argv.includes('--log')) for (const l of log) console.log(l.join('\t'));
process.exit(finished ? 0 : 1);
