grammar Portugol;

options { tokenVocab = PortugolLexer; }

programa
    : PROGRAMA bloco EOF
    ;

bloco
    : LBRACE (declaracao | funcao | procedimento | comando)* RBRACE
    ;

declaracao
    : INTEIRO intDeclList SEMI?
    | REAL_TYPE realDeclList SEMI?
    | CADEIA cadeiaDeclList SEMI?
    | LOGICO boolDeclList SEMI?
    ;

intDeclList  : intDecl (COMMA intDecl)* ;
intDecl      : IDENT (ASSIGN expr)? ;

realDeclList : realDecl (COMMA realDecl)* ;
realDecl     : IDENT (ASSIGN expr)? ;

cadeiaDeclList : cadeiaDecl (COMMA cadeiaDecl)* ;
cadeiaDecl     : IDENT (ASSIGN expr)? ;

boolDeclList : boolDecl (COMMA boolDecl)* ;
boolDecl     : IDENT (ASSIGN expr)? ;

tipo
    : INTEIRO
    | REAL_TYPE
    | CADEIA
    | LOGICO
    ;

funcao
    : FUNCAO tipo? IDENT LPAREN paramList? RPAREN bloco
    ;

procedimento
    : PROCEDIMENTO IDENT LPAREN paramList? RPAREN bloco
    ;

paramList : param (COMMA param)* ;
param     : tipo IDENT ;


comando
    : atribuicao SEMI?
    | ifStmt
    | whileStmt
    | forStmt
    | repeatStmt
    | leiaStmt SEMI?
    | escrevaStmt SEMI?
    | retornoStmt SEMI?
    | chamadaProcedural SEMI?
    | bloco
    ;

atribuicao : lvalue ASSIGN expr ;
lvalue     : IDENT (LBRACK expr RBRACK)* ;

ifStmt     : SE LPAREN expr RPAREN bloco (SENAO (bloco | ifStmt))? ;
whileStmt  : ENQUANTO LPAREN expr RPAREN bloco ;
forStmt    : PARA LPAREN (declaracao | atribuicao)? SEMI? expr? SEMI? atribuicao? RPAREN bloco ;
repeatStmt : REPITA bloco ATE LPAREN expr RPAREN SEMI? ;

leiaStmt  : LEIA LPAREN readList? RPAREN ;
readList  : lvalue (COMMA lvalue)* ;

escrevaStmt : ESCREVA LPAREN exprList? RPAREN ;
exprList    : expr (COMMA expr)* ;

retornoStmt : RETORNE expr? ;
chamadaProcedural : IDENT LPAREN exprList? RPAREN ;


expr
    : expr OR expr            # orExpr
    | expr AND expr           # andExpr
    | NOT expr                # notExpr
    | expr relOp expr         # relExpr
    | expr addOp expr         # addExpr
    | expr mulOp expr         # mulExpr
    | LPAREN expr RPAREN      # parenExpr
    | lvalue                  # varExpr
    | chamadaProcedural       # callExpr
    | literal                 # literalExpr
    ;

relOp  : EQ | NEQ | LT | LTE | GT | GTE ;
addOp  : PLUS | MINUS ;
mulOp  : STAR | DIV | MOD ;

literal
    : INT
    | REAL
    | STRING
    | TRUE
    | FALSE
    ;
