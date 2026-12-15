// Independent streaming binary LRAT verifier, accepting RUP additions only.
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using Clause=vector<int>;
struct DB{Clause c;bool live=false;};
vector<DB> db(1);vector<int> value(1),stamp(1);int epoch=0;
long long rupCount=0,ratCount=0,delCount=0,hintCount=0;int lastId=0;
[[noreturn]] void fail(const string& s){throw runtime_error(s+" at id "+to_string(lastId));}
void var(int l){if(!l||l==INT32_MIN)fail("invalid literal");size_t x=abs(l);if(x>=value.size()){value.resize(x+1);stamp.resize(x+1);}}
int val(int l){var(l);int x=abs(l);return stamp[x]==epoch?value[x]*(l>0?1:-1):0;}
bool assign(int l){int v=val(l);if(v<0)return false;int x=abs(l);stamp[x]=epoch;value[x]=l>0?1:-1;return true;}
void newEpoch(){if(epoch==INT32_MAX){fill(stamp.begin(),stamp.end(),0);epoch=0;}++epoch;}
const Clause& lookup(int id){if(id<=0||size_t(id)>=db.size()||!db[id].live)fail("inactive hint "+to_string(id));return db[id].c;}
void insert(int id,Clause c){if(id<=0)fail("bad id");if(size_t(id)>=db.size())db.resize(id+1);if(db[id].live)fail("reused live id");for(int l:c)var(l);db[id]={move(c),true};}
// Returns true only on an explicit conflict. Nonunit hints are rejected.
bool propagate(const vector<int>& hints,bool conflict=false){for(int id:hints){const auto& c=lookup(id);++hintCount;if(conflict)continue;int unit=0;bool sat=false,multi=false;for(int l:c){int v=val(l);if(v>0){sat=true;break;}if(!v){if(unit&&unit!=l)multi=true;unit=l;}}if(sat)continue;if(multi)fail("nonunit hint "+to_string(id));if(!unit||!assign(unit))conflict=true;}return conflict;}
bool assumeNeg(const Clause& c){bool conflict=false;for(int l:c)if(!assign(-l))conflict=true;return conflict;}
int readLit(FILE* f){uint64_t v=0;for(int s=0;s<=28;s+=7){int b=getc_unlocked(f);if(b==EOF)fail("truncated literal");v|=uint64_t(b&127)<<s;if(b<128){if(v>UINT32_MAX||(v==1))fail("invalid varint");return v&1?-int(v>>1):int(v>>1);}}fail("oversized varint");}
void readCnf(const char* path){ifstream f(path);if(!f)fail("CNF open failed");string line;int n=0,m=0,read=0;while(getline(f,line)){if(line.empty()||line[0]=='c')continue;if(line[0]=='p'){string p,cnf;istringstream(line)>>p>>cnf>>n>>m;if(cnf!="cnf"||n<=0||m<=0)fail("bad header");continue;}if(!m)fail("missing header");istringstream ls(line);Clause c;int x;bool end=false;while(ls>>x){if(x==0){end=true;if(ls>>x)fail("trailing clause data");break;}if(abs(x)>n)fail("literal beyond header");c.push_back(x);}if(!end)fail("missing terminator");insert(++read,move(c));}if(read!=m)fail("clause count mismatch");lastId=m;}
int main(int argc,char**argv){try{if(argc!=3)fail("usage checker formula.cnf proof.lrat");readCnf(argv[1]);FILE* f=fopen(argv[2],"rb");if(!f)fail("proof open failed");setvbuf(f,nullptr,_IOFBF,1<<20);bool empty=false;while(!empty){int op=getc_unlocked(f);if(op==EOF)fail("EOF before empty clause");if(op=='d'){for(int id;(id=readLit(f))!=0;){lookup(id);db[id].live=false;Clause().swap(db[id].c);++delCount;}continue;}if(op!='a')fail("unknown opcode");int id=readLit(f);if(id<=lastId)fail("non-increasing addition id");lastId=id;Clause c;for(int l;(l=readLit(f))!=0;)c.push_back(l);vector<int> prefix;int next;while((next=readLit(f))>0)prefix.push_back(next);if(next<0)fail("RAT hint not supported");newEpoch();bool conflict=propagate(prefix,assumeNeg(c));if(conflict){++rupCount;}else fail("non-RUP addition");empty=c.empty();insert(id,move(c));if((rupCount+ratCount)%500000==0)cerr<<"checked additions="<<rupCount+ratCount<<" RAT="<<ratCount<<" hints="<<hintCount<<"\n";}fclose(f);cout<<"VERIFIED UNSAT: RUP="<<rupCount<<" RAT="<<ratCount<<" deletions="<<delCount<<" hints="<<hintCount<<" final_id="<<lastId<<"\n";return 0;}catch(exception& e){cerr<<e.what()<<"\n";return 1;}}
