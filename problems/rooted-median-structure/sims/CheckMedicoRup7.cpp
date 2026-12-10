// Independent, memory-bounded RUP-only binary LRAT verifier.
// This accepts no RAT additions. An accepted clause is entailed because
// assuming all of its literals false and following unit consequences gives
// a conflict. Deletion only weakens the current formula.
#include <algorithm>
#include <charconv>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
static void req(bool b,const char* s){if(!b)throw runtime_error(s);}
static int binint(istream& f){uint64_t u=0;unsigned sh=0;for(;;){int b=f.get();req(b>=0&&sh<=28,"invalid LRAT integer");u|=uint64_t(b&127)<<sh;if(!(b&128))break;sh+=7;}req(u<=uint64_t(INT32_MAX)*2+1&&u!=1,"invalid LRAT signed integer");return u&1?-int(u>>1):int(u>>1);}
struct Checker {
 vector<vector<int>> db{{}};vector<uint8_t> active{0};vector<int8_t> val;vector<int> touched;
 long long adds=0,hints=0,deletes=0;int vars=0;
 void insert(vector<int> c){db.push_back(move(c));active.push_back(1);}
 void readCNF(const char* path){ifstream f(path);req(bool(f),"cannot open CNF");string p,cnf;int nc;req(bool(f>>p>>cnf>>vars>>nc)&&p=="p"&&cnf=="cnf"&&vars>=0&&nc>=0,"bad CNF header");val.resize(vars+1);for(int k=0;k<nc;k++){vector<int> c;int x;while(true){req(bool(f>>x),"truncated CNF");if(!x)break;req(x!=INT32_MIN&&abs(x)<=vars,"CNF literal out of range");c.push_back(x);}insert(move(c));}string s;req(!(f>>s),"excess CNF tokens");}
 void clear(){for(int x:touched)val[x]=0;touched.clear();}
 bool setlit(int x){req(x!=0&&x!=INT32_MIN&&abs(x)<=vars,"proof literal out of range");int a=abs(x),b=x>0?1:-1;if(val[a])return val[a]==b;val[a]=b;touched.push_back(a);return true;}
 bool conflict(vector<int> const& c){int unit=0;bool many=false;for(int x:c){int a=val[abs(x)]*(x>0?1:-1);if(a>0)return false;if(!a){if(!unit)unit=x;else if(unit!=x)many=true;}}if(many)return false;if(!unit)return true;return !setlit(unit);}
 void verify(const char* path){ifstream f(path,ios::binary);req(bool(f),"cannot open proof");for(;;){int c=f.get();req(c!=EOF,"no verified empty clause");if(c=='d'){for(int z;(z=binint(f));){req(z>0&&size_t(z)<db.size(),"invalid delete id");if(active[z]){active[z]=0;vector<int>().swap(db[z]);}deletes++;}continue;}req(c=='a',"invalid LRAT action");int id=binint(f);req(id>0&&size_t(id)==db.size(),"nonconsecutive addition id");vector<int> clause;clear();bool contradiction=false;for(int x;(x=binint(f));){req(abs(x)<=vars,"proof literal out of range");clause.push_back(x);if(!setlit(-x))contradiction=true;}bool hasHint=false;for(int h;(h=binint(f));){req(h>0&&size_t(h)<db.size()&&active[h],"RAT or invalid hint id");hasHint=true;hints++;if(!contradiction&&conflict(db[h]))contradiction=true;}req(hasHint&&contradiction,"unverified RUP addition");adds++;if(clause.empty()){cout<<"VERIFIED RUP-only LRAT: additions="<<adds<<" deletions="<<deletes<<" hints="<<hints<<endl;return;}insert(move(clause));if(adds%50000==0)cerr<<"checked "<<adds<<" additions, "<<hints<<" hints\n";}}
};
int main(int argc,char**argv){try{req(argc==3,"usage CheckMedicoRup7 CNF BINARY_LRAT");Checker c;c.readCNF(argv[1]);c.verify(argv[2]);return 0;}catch(exception const&e){cerr<<"REJECTED: "<<e.what()<<endl;return 1;}}
