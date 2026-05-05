grammar MiniC;

compileUnit: (funcDef | varDecl)* EOF;

funcDef: T_INT T_ID T_L_PAREN T_R_PAREN block;

block: T_L_BRACE blockItemList? T_R_BRACE;

blockItemList: blockItem+;

blockItem: statement | varDecl;

varDecl: basicType varDef (T_COMMA varDef)* T_SEMICOLON;

basicType: T_INT;

varDef: T_ID;

statement:
	T_RETURN expr T_SEMICOLON			# returnStatement
	| lVal T_ASSIGN expr T_SEMICOLON	# assignStatement
	| block								# blockStatement
	| expr? T_SEMICOLON					# expressionStatement;

expr: addExp;

addExp: mulExp (addOp mulExp)*;
mulExp: unaryExp (mulOp unaryExp)*;
unaryExp:
	T_SUB unaryExp
	| primaryExp
	| T_ID T_L_PAREN realParamList? T_R_PAREN;
primaryExp:
	T_L_PAREN expr T_R_PAREN
	| DECIMAL
	| OCTAL
	| HEX
	| lVal;

addOp: T_ADD | T_SUB;
mulOp: T_MUL | T_DIV | T_MOD;

realParamList: expr (T_COMMA expr)*;

lVal: T_ID;

T_MUL: '*';
T_DIV: '/';
T_MOD: '%';

T_L_PAREN: '(';
T_R_PAREN: ')';
T_SEMICOLON: ';';
T_L_BRACE: '{';
T_R_BRACE: '}';

T_ASSIGN: '=';
T_COMMA: ',';

T_ADD: '+';
T_SUB: '-';

T_RETURN: 'return';
T_INT: 'int';
T_VOID: 'void';

T_ID: [a-zA-Z_][a-zA-Z0-9_]*;

// 数字规则（按优先级从高到低）
HEX: '0' [xX] [0-9a-fA-F]+;
OCTAL: '0' [0-7]*;
DECIMAL: [1-9][0-9]* | '0';

WS: [ \r\n\t]+ -> skip;