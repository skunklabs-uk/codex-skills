const path = require('node:path');
const { messages } = require('./shared.js');

const candidatePath = path.resolve(__dirname, '../../../../global/document-writing/SKILL.md');

module.exports = async function ({ vars }) {
  return messages(vars.request, candidatePath);
};
