const fs = require('node:fs');
const path = require('node:path');

const repoRoot = path.resolve(__dirname, '../../../../');
const baseline = [
  'You write and review documents in Italian. Follow the request and supplied sources.',
  'Keep reader-facing content separate from the benchmark verification notes.',
  fs.readFileSync(path.join(repoRoot, 'global/commercial-writing/SKILL.md'), 'utf8'),
  fs.readFileSync(path.join(repoRoot, 'global/technical-writing/SKILL.md'), 'utf8'),
].join('\n\n');

const benchmarkHarness = [
  'Restituisci prima il testo pronto per il destinatario.',
  'Poi, in una sezione separata non destinata al lettore, elenca le domande di comprensione usate; per ciascuna indica il passaggio che consente di rispondere oppure segnala che il testo non basta.',
  'Rispetta tutti i vincoli della richiesta.',
].join(' ');

function skillBody(filePath) {
  const source = fs.readFileSync(filePath, 'utf8');
  return source.replace(/^---\r?\n[\s\S]*?\r?\n---\s*/, '');
}

function messages(request, candidatePath) {
  const system = candidatePath
    ? `${baseline}\n\n${skillBody(candidatePath)}`
    : baseline;

  return [
    { role: 'system', content: system },
    { role: 'user', content: `${request}\n\n${benchmarkHarness}` },
  ];
}

module.exports = { messages };
