// Strict, standalone checker for the positive-hint RUP subset of ASCII LRAT.
// Usage: c++ -O3 -std=c++17 CPRup35.cpp -o cprup; ./cprup input.cnf proof.lrat
#include <iostream>
#include <fstream>
#include <vector>
#include <sstream>
#include <string>
#include <stdexcept>
#include <cstdint>
#include <limits>
using namespace std;
using I=int64_t;
void req(bool b,const string& m){if(!b)throw runtime_error(m);}
int main(int argc,char**argv){try{
 req(argc==3,"arguments");ifstream f(argv[1]);req(bool(f),"CNF open");
 string line,tag,fmt; I nv=0,nc=0;bool header=false;vector<vector<int>> clauses(1);vector<unsigned char> live(1,0);
 while(getline(f,line)){if(line.empty()||line[0]=='c')continue;istringstream s(line);
  if(!header){req(bool(s>>tag>>fmt>>nv>>nc)&&tag=="p"&&fmt=="cnf"&&nv>0&&nv<=numeric_limits<int>::max()&&nc>=0,"header");header=true;continue;}
  vector<int> c;I v;bool zero=false;while(s>>v){if(v==0){zero=true;break;}req(-nv<=v&&v<=nv,"CNF literal range");c.push_back((int)v);}req(zero&&!(s>>v),"CNF line termination");clauses.push_back(move(c));live.push_back(1);
 }
 req(header&&I(clauses.size())==nc+1,"CNF clause count");
 ifstream p(argv[2]);req(bool(p),"proof open");vector<I> stamp(size_t(nv)+1,0);vector<int8_t> sign(size_t(nv)+1,0);I age=0,last=nc,adds=0,lineno=0;bool empty=false;
 while(getline(p,line)){++lineno;if(line.empty()||line[0]=='c')continue;istringstream s(line);I id;req(bool(s>>id)&&id>0,"line ID");string tok;req(bool(s>>tok),"line token");
  if(tok=="d"){I h;bool zero=false;while(s>>h){if(h==0){zero=true;break;}req(h>0&&h<I(live.size())&&live[h],"delete inactive clause");live[h]=0;vector<int>().swap(clauses[h]);}req(zero&&!(s>>h),"deletion termination");continue;}
  req(id>last&&id<=numeric_limits<int>::max(),"nonfresh addition");last=id;++age;
  vector<int>C;I v=stoll(tok);while(v!=0){req(-nv<=v&&v<=nv,"proof literal range");C.push_back(int(v));req(bool(s>>v),"missing clause terminator");}
  auto val=[&](int l){int j=l>0?l:-l;return stamp[j]!=age?0:(l>0?sign[j]:-sign[j]);};
  auto put=[&](int l){int j=l>0?l:-l;stamp[j]=age;sign[j]=l>0?1:-1;};
  bool conflict=false;for(int l:C){if(val(l)==1){conflict=true;break;}put(-l);}
  bool zero=false;while(s>>v){if(v==0){zero=true;break;}req(!conflict&&v>0&&v<I(live.size())&&live[v],"invalid hint");int unit=0;for(int l:clauses[v]){int t=val(l);req(t!=1,"satisfied hint");if(t==0){req(unit==0||unit==l,"nonunit hint");unit=l;}}if(unit==0)conflict=true;else put(unit);}
  req(zero&&!(s>>v)&&conflict,"no valid RUP conflict");if(id>=I(clauses.size())){clauses.resize(id+1);live.resize(id+1,0);}clauses[id]=move(C);live[id]=1;++adds;if(clauses[id].empty())empty=true;
 }
 req(empty,"no empty clause");cout<<"PASS variables="<<nv<<" clauses="<<nc<<" additions="<<adds<<" proof_lines="<<lineno<<"\n";return 0;
 }catch(const exception&e){cerr<<"FAIL: "<<e.what()<<"\n";return 1;}}
