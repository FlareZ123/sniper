#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <sstream>
#include <string>
#include <vector>
using namespace std;
using Mask=uint32_t;
int pc(Mask x){return __builtin_popcount(x);}
using Pattern=array<Mask,6>;
struct ForestSearch {
 Pattern pat;
 array<Mask,6> rm{},cm{};
 vector<pair<int,int>> E;
 vector<Mask> F;
 vector<unsigned char> forest;
 array<vector<Mask>,20> cand;
 uint64_t pair_ok=0,search_ok=0,fail=0,search_nodes=0;
 ForestSearch(Pattern p):pat(p),forest(1u<<20,0){
   for(int j=0;j<6;j++)for(int i=0;i<6;i++)if(p[j]>>i&1){Mask b=1u<<E.size();rm[i]|=b;cm[j]|=b;E.emplace_back(i,j);}
   assert(E.size()==20);
   for(int a=1;a<64;a++)for(int b=1;b<64;b++){
     array<int,12> par; iota(par.begin(),par.end(),0);
     auto root=[&](int i){while(i!=par[i])i=par[i];return i;};
     Mask f=0;bool ac=true;
     for(int k=0;k<20;k++){auto [i,j]=E[k];if((a>>i&1)&&(b>>j&1)){int x=root(i),y=root(j+6);if(x==y){ac=false;break;}par[x]=y;f|=1u<<k;}}
     if(ac&&f&&!forest[f]){forest[f]=1;F.push_back(f);}
   }
   forest[0]=1;
   sort(F.begin(),F.end(),[](Mask a,Mask b){return pc(a)>pc(b);});
   for(Mask f:F)for(Mask v=f;v;v&=v-1)cand[__builtin_ctz(v)].push_back(f);
 }
 bool merge(Mask P){
   for(int k=0;k<6;k++)if(!(rm[k]&P)||!(cm[k]&P))return true;
   for(int a=0;a<6;a++)for(int b=a+1;b<6;b++)if(forest[(rm[a]|rm[b])&P]||forest[(cm[a]|cm[b])&P])return true;
   return false;
 }
 bool rec(Mask U,Mask P,int left){
   search_nodes++;if(!U)return true;if(!left)return false;
   if(left==1){for(Mask f:cand[__builtin_ctz(U)])if(!(f&~P)&&!(U&~f))return true;return false;}
   int best=-1,nmin=100000;
   for(Mask v=U;v;v&=v-1){int k=__builtin_ctz(v),n=0;for(Mask f:cand[k])if(!(f&~P))n++;if(n<nmin){nmin=n;best=k;}}
   vector<Mask> choices;
   for(Mask f:cand[best])if(!(f&~P))choices.push_back(f&U);
   sort(choices.begin(),choices.end(),[](Mask a,Mask b){int x=pc(a),y=pc(b);return x!=y?x>y:a<b;});
   choices.erase(unique(choices.begin(),choices.end()),choices.end());
   for(Mask f:choices)if(rec(U&~f,P,left-1))return true;
   return false;
 }
 void run(int idx){
   for(Mask P=0;P<(1u<<20);P++){
     if(merge(P)){pair_ok++;continue;}
     if(rec(P,P,5))search_ok++;
     else {fail++;if(fail<=10)printf("FAIL %d %u\n",idx,P);}
   }
   printf("FOREST %d %zu %llu %llu %llu %llu\n",idx,F.size(),(unsigned long long)pair_ok,(unsigned long long)search_ok,(unsigned long long)fail,(unsigned long long)search_nodes);fflush(stdout);
 }
};
int main(int argc,char**argv){
 if(argc<2){fprintf(stderr,"usage: forest rank5.out [index]\n");return 2;}
 ifstream in(argv[1]);assert(in);string line;map<Pattern,int> classes;int total=0;
 while(getline(in,line)){
   if(line.rfind("BAD ",0)!=0)continue;istringstream ss(line);string k;int p,q,m;ss>>k>>p>>q>>m;assert(p==6&&q==6&&m==20);
   Pattern cols{},rr;for(auto&r:rr)ss>>r;
   for(int i=0;i<6;i++)for(int j=0;j<6;j++)if(rr[i]>>(5-j)&1)cols[j]|=1u<<i;
   array<int,6> perm; iota(perm.begin(),perm.end(),0);Pattern best;best.fill(64);
   do{Pattern t{};for(int j=0;j<6;j++)for(int i=0;i<6;i++)if(cols[j]>>i&1)t[j]|=1u<<perm[i];sort(t.begin(),t.end());best=min(best,t);}while(next_permutation(perm.begin(),perm.end()));
   classes[best]++;total++;
 }
 assert(total==100&&classes.size()==28);int idx=0;
 for(auto [pat,n]:classes){if(argc==2||atoi(argv[2])==idx){printf("CLASS %d %d",idx,n);for(auto c:pat)printf(" %u",c);puts("");fflush(stdout);ForestSearch f(pat);f.run(idx);}idx++;}
}
