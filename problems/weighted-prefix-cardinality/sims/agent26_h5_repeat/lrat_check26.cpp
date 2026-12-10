// Strict streaming LRAT-RUP checker. No RAT steps accepted. Each positive
// hint must be unit or conflicting under negated target and previous units.
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <limits>
#include <string>
#include <vector>
using namespace std;
static void fail(const string &s,uint64_t ln=0){cerr<<"REJECT at line "<<ln<<": "<<s<<"\n";exit(1);}
static bool ws(char c){return c==' '||c=='\t'||c=='\r'||c=='\n';}
static void skip(const char*&p){while(*p&&ws(*p))++p;}
static int number(const char*&p,uint64_t ln=0){skip(p);if(!*p)fail("missing number",ln);bool neg=*p=='-';if(neg)++p;if(*p<'0'||*p>'9')fail("expected integer",ln);int64_t x=0;while(*p>='0'&&*p<='9'){x=10*x+*p++-'0';if(x>INT32_MAX)fail("integer overflow",ln);}if(*p&&!ws(*p))fail("bad integer delimiter",ln);return neg?-int(x):int(x);}
struct Clause{vector<int> lits;bool live=false;};
int main(int argc,char**argv){
 if(argc<3){cerr<<"usage: lrat_check26 INPUT.cnf PROOF.lrat [TRIMMED.lrat]\n";return 2;}
 ifstream cnf(argv[1]);if(!cnf)fail("cannot open CNF");string line;int n=0,m=0;bool header=false;
 vector<Clause>C(1);vector<int>pending;int64_t count=0;
 while(getline(cnf,line)){const char*p=line.c_str();skip(p);if(!*p||*p=='c')continue;if(*p=='p'){
   if(header)fail("duplicate header");++p;skip(p);if(string(p,3)!="cnf")fail("bad header");p+=3;n=number(p);m=number(p);skip(p);if(*p||n<0||m<0)fail("bad header values");header=true;C.reserve(size_t(m)+1024);continue;}
  if(!header)fail("missing header");while(*p){int v=number(p);if(v==0){C.push_back({move(pending),true});pending.clear();++count;}else{if(abs(v)>n)fail("CNF literal out of range");pending.push_back(v);}skip(p);}}
 if(!header||count!=m||!pending.empty())fail("bad CNF clause count");
 ifstream pf(argv[2]);if(!pf)fail("cannot open proof");vector<uint32_t>stamp(n+1);vector<int8_t>value(n+1);uint32_t gen=0;uint64_t ln=0,steps=0,hints=0,deleted=0;int last=m,empty=0;vector<int64_t>offsets(m+1,-1);
 auto litval=[&](int v){int a=abs(v);return stamp[a]==gen?int(value[a])*(v>0?1:-1):0;};
 auto setlit=[&](int v){int a=abs(v),val=v>0?1:-1;if(stamp[a]==gen)return int(value[a])==val;stamp[a]=gen;value[a]=int8_t(val);return true;};
 while(true){auto off=pf.tellg();if(!getline(pf,line))break;++ln;const char*p=line.c_str();skip(p);if(!*p||*p=='c')continue;int id=number(p,ln);if(id<=0)fail("bad clause id",ln);skip(p);
  if(*p=='d'){++p;for(;;){int k=number(p,ln);if(!k)break;if(k<1||k>last||k>=int(C.size())||!C[k].live)fail("bad deletion",ln);C[k].live=false;vector<int>().swap(C[k].lits);++deleted;}skip(p);if(*p)fail("trailing deletion tokens",ln);continue;}
  if(id<=last)fail("nonfresh addition id",ln);vector<int>cl;for(;;){int v=number(p,ln);if(!v)break;if(abs(v)>n)fail("proof literal out of range",ln);cl.push_back(v);}
  if(++gen==0){fill(stamp.begin(),stamp.end(),0);gen=1;}
  bool conflict=false;for(int v:cl)if(!setlit(-v)){conflict=true;break;}
  for(;;){int h=number(p,ln);if(!h)break;++hints;if(h<0)fail("RAT hint unsupported",ln);if(h>=id||h>=int(C.size())||!C[h].live)fail("nonlive RUP hint",ln);if(conflict)continue;
   int unit=0;bool sat=false,multi=false;for(int v:C[h].lits){int val=litval(v);if(val==1){sat=true;break;}if(!val){if(unit&&unit!=v){multi=true;break;}unit=v;}}
   if(sat||multi)fail("hint not unit/conflict",ln);if(!unit)conflict=true;else if(!setlit(unit))conflict=true;
  }
  skip(p);if(*p)fail("trailing addition tokens",ln);if(!conflict)fail("RUP chain has no conflict",ln);
  last=id;if(id>=int(C.size()))C.resize(size_t(id)+1);C[id]={move(cl),true};if(id>=int(offsets.size()))offsets.resize(size_t(id)+1,-1);offsets[id]=int64_t(off);++steps;
  if(C[id].lits.empty()){empty=id;break;}
 }
 if(!empty)fail("no verified empty clause",ln);
 cout<<"VERIFIED RUP UNSAT: variables="<<n<<" initial="<<m<<" additions="<<steps<<" hints="<<hints<<" deletions="<<deleted<<" final="<<empty<<"\n";
 if(argc>3){
  // Retain exactly ancestors of the verified empty clause. Only RUP is used,
  // so dropping deletion lines is sound. Renumbering is unnecessary.
  vector<uint8_t>need(size_t(empty)+1,0);need[empty]=1;uint64_t kept=0,bytes=0;
  for(int id=empty;id>m;--id)if(need[id]){if(offsets[id]<0)fail("missing proof ancestor");pf.clear();pf.seekg(offsets[id]);getline(pf,line);const char*p=line.c_str();if(number(p)!=id)fail("offset mismatch");while(number(p)){}for(;;){int h=number(p);if(!h)break;if(h<0||h>=id)fail("bad ancestor");need[h]=1;}++kept;bytes+=line.size()+1;}
  ofstream out(argv[3]);if(!out)fail("cannot open trimmed proof");for(int id=m+1;id<=empty;++id)if(need[id]){pf.clear();pf.seekg(offsets[id]);getline(pf,line);out<<line<<'\n';}if(!out)fail("write error");cout<<"TRIMMED additions="<<kept<<" bytes="<<bytes<<"\n";
 }
}
