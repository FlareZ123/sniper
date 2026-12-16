#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <numeric>
#include <vector>
using namespace std;
using Mask=unsigned;
int k,full;
bool good(Mask m,Mask flags){
 if(!m)return false;
 int first=__builtin_ctz(m),prev=first;
 auto gap=[&](int a,int b){int p=0; for(int j=a;j<b;++j){int i=j%k;p^=1^((i&1)?((flags>>(i/2))&1):0);}return p;};
 for(int j=first+1;j<k;j++)if(m>>j&1){if(!gap(prev,j))return false;prev=j;}
 return gap(prev,first+k);
}
bool connected(const vector<int>&d){
 int b[10];for(int i=0;i<k;i+=2){b[d[i]]=d[i+1];b[d[i+1]]=d[i];}
 int v=0,t=0;do{v=b[v^1];++t;}while(v!=0&&t<=k);
 return t==k/2;
}
int main(){for(int K:{4,6,8,10}){k=K;full=(1<<k)-1;
 vector<Mask> flags,reps;vector<vector<Mask>> goodm(1<<(k/2));
 for(Mask f=0;f<(1u<<(k/2));++f)if(__builtin_popcount(f)%2){flags.push_back(f);bool rep=true;Mask g=f;for(int j=1;j<k/2;++j){g=((g<<1)|(g>>(k/2-1)))&((1u<<(k/2))-1);if(g<f)rep=false;}if(rep)reps.push_back(f);for(Mask m=1;m<=Mask(full);m++)if(good(m,f))goodm[f].push_back(m);}
 vector<int>d(k);iota(d.begin(),d.end(),0);uint64_t orders=0,states=0,fails=0;
 vector<Mask> remap(1<<k);vector<unsigned char> bg(1<<k);
 do{if(!connected(d))continue;++orders;
 for(Mask m=1;m<=Mask(full);++m)remap[m]=remap[m&(m-1)]|(1u<<d[__builtin_ctz(m)]);
 for(Mask e:flags){fill(bg.begin(),bg.end(),0);for(Mask m:goodm[e])bg[remap[m]]=1;
 for(Mask c:reps){++states;vector<Mask> triples,quints;bool pass=false;
 for(Mask m:goodm[c])if(bg[m]){int s=__builtin_popcount(m);if(s==k-3){pass=true;break;}if(s==3)triples.push_back(m);if(s==5)quints.push_back(m);}
 if(!pass){if(k==8){for(Mask t:triples)for(Mask u:triples)if(!(t&u)){pass=true;break;}}
 if(k==10){for(Mask q:quints)for(Mask t:triples)if(!(q&t)){pass=true;break;}if(!pass)for(Mask t:triples)for(Mask u:triples)if(!(t&u))for(Mask v:triples)if(!((t|u)&v)){pass=true;break;}}}
 if(!pass){++fails;if(fails<=3){printf("FAIL k=%d c=%u e=%u d=",k,c,e);for(int x:d)printf("%d,",x);puts("");}}
 }}
 }while(next_permutation(d.begin()+1,d.end()));
 printf("k=%d orders=%llu states=%llu fails=%llu\n",k,(unsigned long long)orders,(unsigned long long)states,(unsigned long long)fails);fflush(stdout);
 }}
