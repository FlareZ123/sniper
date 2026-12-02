// Streaming positive-hint LRAT (RUP-only) checker. Reject RAT or malformed input.
#include <cassert>
#include <climits>
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
#include <string>
#include <fstream>
#include <sstream>
#include <iostream>
using namespace std;
[[noreturn]] void fail(const string &s){cerr<<"REJECT: "<<s<<'\n';exit(1);}
int main(int argc,char **argv){
 if(argc!=3)fail("usage: check_rup formula.cnf proof.lrat");
 ifstream f(argv[1]);string line;int n=0,m=0;bool header=false;
 vector<vector<int>> cs(1);vector<unsigned char> live(1);
 while(getline(f,line)){
  if(line.empty()||line[0]=='c')continue;
  istringstream q(line);
  if(!header){string a,b;if(!(q>>a>>b>>n>>m)||a!="p"||b!="cnf"||n<=0||m<0)fail("DIMACS header");header=true;continue;}
  vector<int> c;int x;bool z=false;
  while(q>>x){if(x==0){z=true;break;}if(x < -n || x > n)fail("CNF literal range");c.push_back(x);}
  string extra;if(!z||q>>extra)fail("DIMACS clause terminator");cs.push_back(move(c));live.push_back(1);
 }
 if(!header||cs.size()!=size_t(m)+1)fail("DIMACS count");
 ifstream p(argv[2]);if(!p)fail("open proof");
 vector<int8_t> as(n+1);vector<int> trail;uint64_t adds=0,dels=0,hints=0;int last=m;bool empty=false;
 auto val=[&](int x)->int {return x>0?as[x]:-as[-x];};
 auto put=[&](int x)->bool{int i=abs(x),a=x>0?1:-1;if(as[i])return as[i]==a;as[i]=a;trail.push_back(i);return true;};
 auto clear=[&](){for(int i:trail)as[i]=0;trail.clear();};
 while(getline(p,line)){
  const char *s=line.c_str();char *end;long id=strtol(s,&end,10);if(end==s||id<=0||id>INT_MAX)fail("proof id");s=end;while(*s==' '||*s=='\t')++s;
  if(*s=='d'){
   if(id!=last)fail("unexpected deletion index");++s;
   while(true){long x=strtol(s,&end,10);if(end==s||x<0||x>INT_MAX)fail("deletion index");s=end;if(!x)break;if(x>=long(cs.size())||!live[x])fail("deletion of inactive clause");vector<int>().swap(cs[x]);live[x]=0;dels++;}
   while(*s==' '||*s=='\t'||*s=='\r')++s;if(*s)fail("trailing deletion tokens");continue;
  }
  if(id<=last)fail("non-increasing addition id");
  vector<int> c;bool conflict=false;
  while(true){long x=strtol(s,&end,10);if(end==s||x < -n || x > n)fail("addition literal");s=end;if(!x)break;c.push_back(int(x));if(!put(-int(x)))conflict=true;}
  while(true){long h=strtol(s,&end,10);if(end==s||h<0||h>INT_MAX)fail("not positive-hint RUP");s=end;if(!h)break;
   if(h>=long(cs.size())||!live[h])fail("hint not active");hints++;if(conflict)continue;
   int unit=0,un=0;bool sat=false;for(int x:cs[h]){int a=val(x);if(a>0){sat=true;break;}if(a==0){unit=x;un++;}}
   if(sat||un>1)fail("hint not unit or conflicting");if(un==0)conflict=true;else if(!put(unit))conflict=true;
  }
  while(*s==' '||*s=='\t'||*s=='\r')++s;if(*s)fail("trailing addition tokens");
  clear();if(!conflict)fail("RUP failed");last=int(id);cs.resize(last+1);live.resize(last+1);cs[last]=move(c);live[last]=1;adds++;
  if(cs[last].empty()){empty=true;break;}
 }
 if(!empty)fail("no proved empty clause");
 cout<<"RUP ACCEPT: "<<m<<" input clauses; "<<adds<<" additions; "<<dels<<" deletions; "<<hints<<" hints\n";
}
