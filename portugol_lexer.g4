lexer grammar PortugolLexer;

PROGRAMA    : 'programa' ;
INTEIRO     : 'inteiro' ;
REAL_TYPE   : 'real' ;
CADEIA      : 'cadeia' ;
LOGICO      : 'logico' ;

FUNCAO      : 'funcao' ;
PROCEDIMENTO: 'procedimento' ;
SE          : 'se' ;
SENAO       : 'senao' ;
ENQUANTO    : 'enquanto' ;
PARA        : 'para' ;
REPITA      : 'repita' ;
ATE         : 'ate' ;
LEIA        : 'leia' ;
ESCREVA     : 'escreva' ;
RETORNE     : 'retorne' ;
OR          : 'ou' ;
AND         : 'e' ;
NOT         : 'nao' ;
TRUE        : 'verdadeiro' ;
FALSE       : 'falso' ;

// Op. Lógicos
EQ     : '==' ;
NEQ    : '!=' ;
LTE    : '<=' ;
GTE    : '>=' ;
LT     : '<' ;
GT     : '>' ;

ASSIGN : '=' ;
PLUS   : '+' ;
MINUS  : '-' ;
STAR   : '*' ;
DIV    : '/' ;
MOD    : '%' ;


// Símbolos
SEMI   : ';' ;
COMMA  : ',' ;
LPAREN : '(' ;
RPAREN : ')' ;
LBRACE : '{' ;
RBRACE : '}' ;
LBRACK : '[' ;
RBRACK : ']' ;

STRING
    : '"' (~["\\\r\n] | '\\' .)* '"'
    ;

REAL
    : [0-9]+ '.' [0-9]+
    ;

INT
    : [0-9]+
    ;

LINE_COMMENT
    : '//' ~[\r\n]* -> skip
    ;

BLOCK_COMMENT
    : '/*' .*? '*/' -> skip
    ;

WS
    : [ \t\r\n]+ -> skip
    ;

IDENT
    : [a-zA-Z_] [a-zA-Z0-9_]*
    ;
