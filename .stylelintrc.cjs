'use strict';

module.exports = {
  extends: ['stylelint-config-standard'],
  rules: {
    // Allow Tailwind CSS v4 @import syntax without url()
    'import-notation': null,
    // Allow Tailwind CSS v4 @plugin at-rule
    'at-rule-no-unknown': [
      true,
      {
        ignoreAtRules: ['plugin'],
      },
    ],
    // Allow empty line flexibility for Tailwind imports
    'at-rule-empty-line-before': null,
    // Allow empty CSS files
    'no-empty-source': null,
  },
};
