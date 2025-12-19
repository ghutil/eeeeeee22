grammar ConfigLanguage;

program: (statement ';'?)* EOF;

statement:
    comment
    | constant_decl
    | struct_decl
    ;

comment: '||' ~[\r\n]*;

constant_decl: 'set' NAME '=' value;

struct_decl: 'struct' '{' struct_member (',' struct_member)* '}';

struct_member: NAME '=' value;

value:
    NUMBER              # NumberValue
    | NAME              # NameValue
    | struct_decl       # StructValue
    | const_expression  # ConstExprValue
    ;

const_expression: '.' operator expr_list '.';

operator: ADD | SUB | MUL | MIN;
expr_list: value (value)*;

ADD: '+';
SUB: '-';
MUL: '*';
MIN: 'min';

NAME: [A-Z]+;
NUMBER: [+-]?[0-9]+'.'[0-9]+;

WS: [ \t\r\n]+ -> skip;