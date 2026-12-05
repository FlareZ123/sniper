// Independent checker for the positive-hint (RUP-only) text LRAT fragment.
// A successful run establishes UNSAT of the input DIMACS formula by unit
// propagation; RAT additions are rejected, not trusted.
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
struct Scan {
 FILE *f;explicit Scan(const char*p){f=fopen(p,"rb");if(!f)throw runtime_error("open input");}~Scan(){fclose(f);}
 string token(){int c;do{c=getc_unlocked(f);}while(c!=EOF&&c<=32);if(c==EOF)return {};string s;do{s+=(char)c;c=getc_unlocked(f);}while(c!=EOF&&c>32);return s;}
 bool integer(int64_t &v){int c;do{c=getc_unlocked(f);}while(c!=EOF&&c<=32);if(c==EOF)return false;bool neg=c=='-';if(neg)c=getc_unlocked(f);if(c<'0'||c>'9')throw runtime_error("expected integer");v=0;do{if(v>(INT64_MAX-(c-'0'))/10)throw runtime_error("integer overflow");v=v*10+c-'0';c=getc_unlocked(f);}while(c>='0'&&c<='9');if(c!=EOF&&c>32)throw runtime_error("bad token");if(neg)v=-v;return true;}
 int64_t integer(){int64_t v;if(!integer(v))throw runtime_error("unexpected EOF");return v;}
};
struct Clause{size_t off;uint32_t len;bool active;};
struct Check {
 int n; vector<int> lits;vector<Clause> db{{0,0,false}};vector<int8_t> asg;vector<int> touched;
 uint64_t adds=0,deletes=0,hints=0,base=0;bool empty=false;
 void add(int64_t id,const vector<int>&v){if(id<=0||id<(int64_t)db.size()||id>1000000000)throw runtime_error("bad clause ID");db.resize((size_t)id+1,{0,0,false});db[id]={lits.size(),(uint32_t)v.size(),true};lits.insert(lits.end(),v.begin(),v.end());}
 int literal(int64_t x){if(x==0||x<-(int64_t)n||x>n)throw runtime_error("literal out of range");return (int)x;}
 bool set(int l){int v=abs(l),s=l>0?1:-1;if(asg[v])return asg[v]==s;asg[v]=s;touched.push_back(v);return true;}
 void reset(){for(int v:touched)asg[v]=0;touched.clear();}
 void load(const char*path){Scan in(path);if(in.token()!="p"||in.token()!="cnf")throw runtime_error("DIMACS header");int64_t nn=in.integer(),nc=in.integer();if(nn<=0||nn>INT32_MAX||nc<0||nc>1000000000)throw runtime_error("DIMACS sizes");n=nn;asg.resize(n+1);db.reserve((size_t)nc+1);vector<int> a;for(int64_t i=1;i<=nc;++i){a.clear();for(int64_t l;(l=in.integer());)a.push_back(literal(l));add(i,a);if(a.empty())empty=true;}if(!in.token().empty())throw runtime_error("extra DIMACS tokens");base=nc;}
 void proof(const char*path){Scan in(path);vector<int>a;while(true){int64_t id;if(!in.integer(id))break;string t=in.token();if(t.empty())throw runtime_error("truncated LRAT action");if(t=="d"){
      for(int64_t j;(j=in.integer());){if(j<=0||j>=(int64_t)db.size())throw runtime_error("delete ID out of range");db[j].active=false;++deletes;}continue;
   }
   a.clear();int64_t l=stoll(t);if(l){a.push_back(literal(l));while((l=in.integer()))a.push_back(literal(l));}
   bool conflict=false;for(int x:a)if(!set(-x))conflict=true;
   for(int64_t j;(j=in.integer());){if(j<=0)throw runtime_error("RAT/negative hint unsupported");if(j>=(int64_t)db.size()||!db[j].active)throw runtime_error("hint not active");++hints;if(conflict)continue;
      auto c=db[j];int unit=0;bool sat=false,multi=false;for(size_t z=c.off;z<c.off+c.len;++z){int x=lits[z],v=asg[abs(x)]*(x>0?1:-1);if(v>0){sat=true;break;}if(!v){if(unit&&unit!=x)multi=true;unit=x;}}
      if(sat)continue; // a satisfied hint is irrelevant, but cannot create a contradiction
      if(multi)throw runtime_error("nonunit RUP hint");if(!unit)conflict=true;else if(!set(unit))conflict=true;
   }
   if(!conflict)throw runtime_error("RUP failed at ID "+to_string(id));reset();add(id,a);++adds;if(a.empty()){empty=true;break;}
 }
 if(!empty)throw runtime_error("no derived empty clause");cout<<"PASS RUP UNSAT base="<<base<<" additions="<<adds<<" deletions="<<deletes<<" hints="<<hints<<" final_id="<<db.size()-1<<endl;
 }
};
int main(int argc,char**argv){try{if(argc!=3)throw runtime_error("usage: check_rup_lrat formula.cnf proof.lrat");Check c;c.load(argv[1]);c.proof(argv[2]);}catch(exception const&e){cerr<<"FAIL "<<e.what()<<endl;return 1;}}
