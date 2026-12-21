// Writes tools/_planes.lua: collision planes (with bevels) of the course, used by tools/test-movement.lua.
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { buildWorld, C, K } from './course.mjs';
const here = path.dirname(fileURLToPath(import.meta.url));
const brushes = buildWorld();
// sim (x, y, z) -> Roblox (x, z, -y): a plane n.p = d keeps its form under the mapping
const out = ['return {'];
for (const b of brushes) {
  out.push('{');
  for (const p of b.planes) {
    const n = [p.x, p.z, -p.y]; // Roblox-space normal; d is in units
    out.push(`{${n[0]},${n[1]},${n[2]},${p.d * K}},`);
  }
  out.push('},');
}
out.push('}');
fs.writeFileSync(path.join(here, '_planes.lua'), out.join('\n'));
console.log('planes written for', brushes.length, 'brushes');
