const { messages } = require('./shared.js');

module.exports = async function ({ vars }) {
  return messages(vars.request);
};
