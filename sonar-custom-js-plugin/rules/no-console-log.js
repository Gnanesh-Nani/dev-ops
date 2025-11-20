module.exports = {
  meta: {
    type: "suggestion",
    docs: {
      description: "Do not use console.log() in production code",
      category: "Best Practices",
      recommended: false
    },
    messages: {
      noConsole: "Avoid using console.log()"
    }
  },
  create: function(context) {
    return {
      MemberExpression(node) {
        if (
          node.object.name === "console" &&
          node.property.name === "log"
        ) {
          context.report({
            node,
            messageId: "noConsole"
          });
        }
      }
    };
  }
};
