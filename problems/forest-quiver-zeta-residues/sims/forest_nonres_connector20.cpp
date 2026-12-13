#include <gmpxx.h>
#include <iostream>
#include <fstream>
#include <vector>
#include <unordered_map>
#include <cstdint>
#include <chrono>
#include <cassert>
using namespace std;
struct Cut {int m,l,s;mpz_class val;};
struct Group {int A,B;mpz_class target;};
struct Candidate {int i,g;mpz_class target;};
int main(int argc,char**argv){
 if(argc!=2)return 2;
 ifstream in(argv[1]);int w,K,deg,ng;mpz_class N;
 if(!(in>>w>>K>>N>>deg>>ng))return 3;
 vector<Group> G(ng);for(auto &g:G)in>>g.A>>g.B>>g.target;
 vector<Cut> C;Cut c;while(in>>c.m>>c.l>>c.s>>c.val)C.push_back(c);
 unordered_multimap<uint64_t,int> lookup;vector<Candidate>D;
 mpz_class inverse,prod;
 long long one=0,three=0,pairs=0;
 for(int i=0;i<(int)C.size();++i){auto &q=C[i];
   assert(mpz_invert(inverse.get_mpz_t(),q.val.get_mpz_t(),N.get_mpz_t()));
   for(int g=0;g<ng;g++)if(G[g].A<=q.l&&q.l<=5-G[g].B){
     if(q.val==G[g].target){cout<<1<<' '<<w<<' '<<G[g].A<<' '<<G[g].B<<' '<<q.m<<' '<<q.l<<' '<<q.s<<'\n';one++;}
     mpz_mul(prod.get_mpz_t(),G[g].target.get_mpz_t(),inverse.get_mpz_t());
     mpz_mod(prod.get_mpz_t(),prod.get_mpz_t(),N.get_mpz_t());
     D.push_back({i,g,prod});lookup.emplace(mpz_get_ui(prod.get_mpz_t()),D.size()-1);
   }
 }
 for(int i=0;i<(int)C.size();++i){auto &a=C[i];
   for(int j=i+1;j<(int)C.size();++j){auto &b=C[j];
     if(b.m<=a.m||b.l<a.l||b.m==725)continue;
     // A=B=1 is not feasible for every w, but this superset scan
     // rejects all infeasible multiplicities after lookup.
     ++pairs;mpz_mul(prod.get_mpz_t(),a.val.get_mpz_t(),b.val.get_mpz_t());
     mpz_mod(prod.get_mpz_t(),prod.get_mpz_t(),N.get_mpz_t());
     auto range=lookup.equal_range(mpz_get_ui(prod.get_mpz_t()));
     for(auto it=range.first;it!=range.second;++it){auto &q=D[it->second];auto &z=C[q.i];auto &g=G[q.g];
       if(z.m<=b.m||z.l<b.l||a.l<g.A||z.l>5-g.B||q.target!=prod)continue;
       cout<<3<<' '<<w<<' '<<g.A<<' '<<g.B<<' '<<a.m<<' '<<a.l<<' '<<a.s<<' '<<b.m<<' '<<b.l<<' '<<b.s<<' '<<z.m<<' '<<z.l<<' '<<z.s<<'\n';three++;
     }
   }
 }
 cout<<"# "<<w<<" cuts "<<C.size()<<" pairs "<<pairs<<" one "<<one<<" three "<<three<<"\n";
}
