// Standalone textual LRAT RUP-only checker. Rejects RAT additions, malformed
// references, and proof prefixes without a checked empty clause.
#include <cassert>
#include <charconv>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
void req(bool b,const char* why){if(!b)throw runtime_error(why);}
struct Scan{const char* p;const char* e;Scan(const string& s):p(s.data()),e(p+s.size()){}void ws(){while(p<e&&*p<=' ')++p;}bool end(){ws();return p==e;}int integer(){ws();int v;auto r=from_chars(p,e,v);req(r.ec==errc()&&r.ptr!=p,"bad integer");p=r.ptr;return v;}bool deletion(){ws();if(p<e&&*p=='d'){++p;return true;}return false;}};
int main(int argc,char**argv){try{req(argc==3,"usage: check_rup input.cnf proof.lrat");ifstream cnf(argv[1]);req(bool(cnf),"missing CNF");string line;int n=0,m=0;bool header=false;vector<vector<int>> db(1);vector<unsigned char> live(1);vector<int> c;
 while(getline(cnf,line)){if(line.empty()||line[0]=='c')continue;if(line[0]=='p'){req(!header,"duplicate header");istringstream ss(line);string p,fmt;ss>>p>>fmt>>n>>m;req(p=="p"&&fmt=="cnf"&&n>0&&m>=0,"header");header=true;continue;}req(header,"missing header");Scan s(line);while(!s.end()){int v=s.integer();if(v){req(v>=-n&&v<=n,"literal range");c.push_back(v);}else{db.push_back(c);live.push_back(1);c.clear();}}}
 req(header&&c.empty()&&db.size()==size_t(m+1),"CNF clause count");vector<signed char> val(n+1);vector<int> touched;auto assign=[&](int v){int x=abs(v);req(x>0&&x<=n,"assignment range");signed char sign=v>0?1:-1;if(val[x])return val[x]==sign;val[x]=sign;touched.push_back(x);return true;};auto clear=[&](){for(int x:touched)val[x]=0;touched.clear();};
 ifstream proof(argv[2]);req(bool(proof),"missing proof");long long additions=0,deletions=0,hints=0;int last=m;bool empty=false;
 while(getline(proof,line)){if(line.empty()||line[0]=='c')continue;Scan s(line);int id=s.integer();req(id>0,"bad proof ID");if(s.deletion()){for(;;){int x=s.integer();if(!x)break;req(x>0&&size_t(x)<live.size(),"bad delete ID");if(live[x]){live[x]=0;vector<int>().swap(db[x]);++deletions;}}req(s.end(),"delete trailing data");continue;}
  req(id>last,"nonincreasing addition ID");last=id;c.clear();bool conflict=false;for(;;){int v=s.integer();if(!v)break;req(v>=-n&&v<=n,"proof literal range");c.push_back(v);if(!assign(-v))conflict=true;}
  for(;;){int h=s.integer();if(!h)break;req(h>0,"RAT not supported");req(size_t(h)<live.size()&&live[h],"inactive hint");++hints;if(conflict)continue;int u=0,un=0;bool satisfied=false;for(int v:db[h]){signed char a=val[abs(v)];if(a==0){u=v;++un;}else if((v>0&&a==1)||(v<0&&a==-1)){satisfied=true;break;}}
   if(satisfied)continue;if(un==0)conflict=true;else if(un==1){if(!assign(u))conflict=true;}
  }
  req(s.end(),"addition trailing data");req(conflict,"RUP check failed");clear();if(size_t(id)>=db.size()){db.resize(id+1);live.resize(id+1);}req(!live[id],"duplicate ID");db[id]=c;live[id]=1;++additions;if(c.empty()){empty=true;break;}
 }
 req(empty,"no checked empty clause");cout<<"PASS additions="<<additions<<" deletions="<<deletions<<" hints="<<hints<<" empty_id="<<last<<'\n';return 0;
 }catch(const exception& e){cerr<<"FAIL "<<e.what()<<'\n';return 1;}}
