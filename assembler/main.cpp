#include <iostream>
#include <string>
#include <cstdint>
using namespace std;
int main() {

    string opcode_citit;
    uint32_t instructiune_asamblata; //vreau sa fiu sigur ca are 32 de biti
    uint32_t opcode;
    uint32_t dest;
    uint32_t op0;
    uint32_t op1;
    uint32_t value;
    int contor_instructiuni=0;
    do{
        cin>>opcode_citit; //cin o sa mi citeasca primul cuvant, nu pana la finalul liniei
        instructiune_asamblata=0;
        if(opcode_citit == "NOP"){
            opcode=0;
            dest=0;
            op0=0;
            op1=0;
            value=0;
            instructiune_asamblata=
                    ((opcode&15)<<28) | //fac AND cu 15 pentru a pastra ultimii 4 biti din variabila de 32; shifted la stg cu 28 pentru a-i plasa pe pozitiile [31:28];
                    ((dest&15)<<24) |
                    ((op0&15)<<20) |
                    ((op1&15)<<16) |
                    ((value&65535)<<0); //fac OR intre ele <=> adunare
        }
        else if(opcode_citit == "ADD"){
            opcode=1;
            //acum va trebui sa citim dest, op0 si op1 pentru ca avem nevoie de ele
            char a;
            cin>>a>>dest; //citim un caracter ianintea destinatiei, adica "R" de la registru
            //getchar(); //trebuie consumat si SPACE dintre numere; putea fi folosit si pentru R
            cin>>a>>op0;
            //getchar();
            cin>>a>>op1;
            value=0;
            instructiune_asamblata=
                    ((opcode&15)<<28) | //fac AND cu 15 pentru a pastra ultimii 4 biti din variabila de 32; shifted la stg cu 28 pentru a-i plasa pe pozitiile [31:28];
                    ((dest&15)<<24) |
                    ((op0&15)<<20) |
                    ((op1&15)<<16) |
                    ((value&65535)<<0); //fac OR intre ele <=> adunare
        }

        else if(opcode_citit == "SUB"){
            opcode=2;
            char a;
            cin>>a>>dest;
            getchar();
            cin>>a>>op0;
            getchar();
            cin>>a>>op1;
            value=0;
            instructiune_asamblata=
                    ((opcode&15)<<28) |
                    ((dest&15)<<24) |
                    ((op0&15)<<20) |
                    ((op1&15)<<16) |
                    ((value&65535)<<0);
        }
        else if(opcode_citit == "MULT"){
            opcode=3;
            char a;
            cin>>a>>dest;
            getchar();
            cin>>a>>op0;
            getchar();
            cin>>a>>op1;
            value=0;
            instructiune_asamblata=
                    ((opcode&15)<<28) | //fac AND cu 15 pentru a pastra ultimii 4 biti din variabila de 32; shifted la stg cu 28 pentru a-i plasa pe pozitiile [31:28];
                    ((dest&15)<<24) |
                    ((op0&15)<<20) |
                    ((op1&15)<<16) |
                    ((value&65535)<<0); //fac OR intre ele <=> adunare
        }
        else if(opcode_citit == "SHR"){
            opcode=4;
            char a;
            cin>>a>>dest;
            getchar();
            cin>>a>>op1;
            getchar();
            op0=0;
            value=0;
            instructiune_asamblata=
                    ((opcode&15)<<28) |
                    ((dest&15)<<24) |
                    ((op0&15)<<20) |
                    ((op1&15)<<16) |
                    ((value&65535)<<0);
        }
        else if(opcode_citit == "AND"){
            opcode=6;
            char a;
            cin>>a>>dest;
            getchar();
            cin>>a>>op0;
            getchar();
            cin>>a>>op1;
            getchar();
            value=0;
            instructiune_asamblata=
                    ((opcode&15)<<28) |
                    ((dest&15)<<24) |
                    ((op0&15)<<20) |
                    ((op1&15)<<16) |
                    ((value&65535)<<0);
        }
        else if(opcode_citit == "OR"){
            opcode=7;
            char a;
            cin>>a>>dest;
            getchar();
            cin>>a>>op0;
            getchar();
            cin>>a>>op1;
            getchar();
            value=0;
            instructiune_asamblata=
                    ((opcode&15)<<28) |
                    ((dest&15)<<24) |
                    ((op0&15)<<20) |
                    ((op1&15)<<16) |
                    ((value&65535)<<0);
        }
        else if(opcode_citit == "XOR"){
            opcode=8;
            char a;
            cin>>a>>dest;
            getchar();
            cin>>a>>op0;
            getchar();
            cin>>a>>op1;
            getchar();
            value=0;
            instructiune_asamblata=
                    ((opcode&15)<<28) |
                    ((dest&15)<<24) |
                    ((op0&15)<<20) |
                    ((op1&15)<<16) |
                    ((value&65535)<<0);
        }
        else if(opcode_citit == "VL"){
            opcode=10;
            char a;
            cin>>a>>dest;
            getchar();
            cin>>value;
            op1=0;
            op0=0;
            instructiune_asamblata=
                    ((opcode&15)<<28) |
                    ((dest&15)<<24) |
                    ((op0&15)<<20) |
                    ((op1&15)<<16) |
                    ((value&65535)<<0);
        }
        else if(opcode_citit == "JMP"){
            opcode=11;
            getchar();
            cin>>value;
            dest=0;
            op1=0;
            op0=0;
            instructiune_asamblata=
                    ((opcode&15)<<28) |
                    ((dest&15)<<24) |
                    ((op0&15)<<20) |
                    ((op1&15)<<16) |
                    ((value&65535)<<0);
        }
        else if(opcode_citit == "JMPZ"){
            opcode=12;
            getchar();
            cin>>value;
            dest=0;
            op1=0;
            op0=0;
            instructiune_asamblata=
                    ((opcode&15)<<28) |
                    ((dest&15)<<24) |
                    ((op0&15)<<20) |
                    ((op1&15)<<16) |
                    ((value&65535)<<0);
        }
        else if(opcode_citit == "STORE"){
            opcode=13;
            char a;
            cin>>a>>op0;
            getchar();
            cin>>a>>op1;
            dest=0;
            value=0;
            instructiune_asamblata=
                    ((opcode&15)<<28) |
                    ((dest&15)<<24) |
                    ((op0&15)<<20) |
                    ((op1&15)<<16) |
                    ((value&65535)<<0);
        }
        else if(opcode_citit == "LOAD"){
            opcode=14;
            char a;
            cin>>a>>dest;
            getchar();
            cin>>a>>op0;
            op1=0;
            value=0;
            instructiune_asamblata=
                    ((opcode&15)<<28) |
                    ((dest&15)<<24) |
                    ((op0&15)<<20) |
                    ((op1&15)<<16) |
                    ((value&65535)<<0);
        }
        else if(opcode_citit == "HALT"){
            opcode=15;
            dest=0;
            op0=0;
            op1=0;
            value=0;
            instructiune_asamblata=
                    ((opcode&15)<<28) | //fac AND cu 15 pentru a pastra ultimii 4 biti din variabila de 32; shifted la stg cu 28 pentru a-i plasa pe pozitiile [31:28];
                    ((dest&15)<<24) |
                    ((op0&15)<<20) |
                    ((op1&15)<<16) |
                    ((value&65535)<<0); //fac OR intre ele <=> adunare
        }
        cout<<"DUT.instr_mem_0.mem_instr["<<contor_instructiuni<<"] = 32'b";
        for(int i=31; i>=0; i--) //afisare descrescatoare a bitilor
        {
            cout<<((instructiune_asamblata&(1<<i)) >> i);
            if(i%4==0 && i!=0)
                cout<<'_';
        }
        contor_instructiuni++;
        cout<<";";
        cout<<endl;

    }
    while(opcode_citit!="HALT");

    return 0;
}
