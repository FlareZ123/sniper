// Independent textual RUP-only LRAT checker; rejects RAT hints.
#include <algorithm>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
static void req(bool b,const string& msg){if(!b)throw runtime_error(msg);}
int main(int argc,char**argv){try{
 req(argc==3,"usage: check_rup formula.cnf proof.lrat");
 ifstream in(argv[1]);req(bool(in),"cannot read CNF");
 string p,cnf;int nv,nc;req(bool(in>>p>>cnf>>nv>>nc)&&p=="p"&&cnf=="cnf"&&nv>0&&nc>0,"bad header");
 vector<vector<int>> db(nc+1);vector<char> alive(nc+1,1);alive[0]=0;
 for(int i=1;i<=nc;i++){int x;while(in>>x&&x){req(abs(x)<=nv,"literal out of range");db[i].push_back(x);}req(bool(in),"unterminated CNF clause");}
 string extra;req(!(in>>extra),"extra CNF text");
 ifstream proof(argv[2]);req(bool(proof),"cannot read proof");
 string line;int last=nc;uint64_t adds=0,dels=0,hints=0;bool empty=false;
 vector<int8_t> asn(nv+1);
 auto assign=[&](int x){req(x!=0&&abs(x)<=nv,"assignment out of range");auto &a=asn[abs(x)];int8_t v=x>0?1:-1;if(a==-v)return false;a=v;return true;};
 while(getline(proof,line)){
  if(line.empty()||line[0]=='c')continue;
  istringstream ls(line);int id;string token;req(bool(ls>>id>>token),"malformed proof line");
  if(token=="d"){
   req(id>=last,"backward deletion label");int x;while(ls>>x&&x){req(x>0&&x<(int)db.size()&&alive[x],"invalid deletion");alive[x]=0;vector<int>().swap(db[x]);++dels;}req(bool(ls),"unterminated deletion");req(!(ls>>extra),"trailing deletion tokens");continue;
  }
  req(id>last,"nonincreasing addition id");last=id;
  vector<int> cl;size_t pos=0;int x=stoi(token,&pos);req(pos==token.size(),"bad literal token");
  while(x){req(abs(x)<=nv,"proof literal out of range");cl.push_back(x);req(bool(ls>>x),"unterminated addition");}
  fill(asn.begin(),asn.end(),0);bool conflict=false;
  for(int lit:cl)if(!assign(-lit))conflict=true;
  while(ls>>x&&x){
   ++hints;req(x>0&&x<id&&x<(int)db.size()&&alive[x],"invalid/RAT hint");
   if(conflict)continue;
   int unit=0;bool satisfied=false;int undecided=0;
   for(int lit:db[x]){int v=asn[abs(lit)]*(lit>0?1:-1);if(v>0){satisfied=true;break;}if(!v){if(unit!=lit){unit=lit;++undecided;}if(undecided>1)break;}}
   req(!satisfied&&undecided<=1,"hint is not unit or conflicting");
   if(!undecided)conflict=true;else if(!assign(unit))conflict=true;
  }
  req(bool(ls),"unterminated hints");req(!(ls>>extra),"trailing proof tokens");req(conflict,"RUP did not derive contradiction");
  db.resize(id+1);alive.resize(id+1,0);db[id]=move(cl);alive[id]=1;++adds;
  if(db[id].empty()){empty=true;break;}
 }
 req(empty,"no checked empty clause");
 cout<<"VERIFIED RUP UNSAT: variables="<<nv<<" original="<<nc<<" additions="<<adds<<" deletions="<<dels<<" hints="<<hints<<"\n";
 return 0;
 }catch(const exception&e){cerr<<"REJECT: "<<e.what()<<"\n";return 1;}}
