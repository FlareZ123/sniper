// Eight-cycle relation grouping for scalar decagon palettes.
// Compile from same directory as the catalogue source.
// argv: scalar catalogue, prefix; writes prefix_{groups,map,counts}.txt.
// Map: scalar id, group id; -1=rank3 at mass4, -2=no mass3 relation.
#define main catalogue_main
#include "exclusive_m4_catalogue_agent31.cpp"
#undef main
using P=array<int,5>;using V3=array<int,3>;using Q3=array<V3,5>;
uint64_t rank1key(R a){array<int,5>w{-accumulate(a.begin(),a.end(),0),a[0],a[1],a[2],a[3]},z=w;for(int&x:z)x=-x;sort(w.begin(),w.end());sort(z.begin(),z.end());w=min(w,z);uint64_t k=0;for(int x:w)k=(k<<4)|(x+8);return k;}
uint64_t rank2key(R a,R b){array<int,5>A{-accumulate(a.begin(),a.end(),0),a[0],a[1],a[2],a[3]},B{-accumulate(b.begin(),b.end(),0),b[0],b[1],b[2],b[3]};array<int,5> p{0,1,2,3,4};uint64_t best=UINT64_MAX;do{R u{},v{};for(int t=0;t<4;t++)u[t]=A[p[t+1]],v[t]=B[p[t+1]];best=min(best,key(wedge(u,v)));}while(next_permutation(p.begin(),p.end()));return best;}
Q3 proj1(R a){int p=0;while(!a[p])p++;Q3 q{};for(int i=0;i<4;i++){int j=0;for(int k=0;k<4;k++)if(k!=p)q[i+1][j++]=a[p]*(k==i)-a[k]*(p==i);}return q;}
int ev(R r,P p){int z=0;for(int j=0;j<4;j++)z+=r[j]*p[j+1];return z;}
bool independent3(R a,R b,R c){for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)if(a[i]*(b[j]*c[k]-b[k]*c[j])-a[j]*(b[i]*c[k]-b[k]*c[i])+a[k]*(b[i]*c[j]-b[j]*c[i]))return true;return false;}
int main(int argc,char**argv){auto rr=residuals(4),r3=residuals(3);ifstream f(argv[1]);assert(f);string pre=argv[2];P p;int i=0;map<pair<int,uint64_t>,int>idx;vector<int> n,rank;ofstream qs(pre+"_groups.txt"),ids(pre+"_map.txt");int no3=0,three=0;
while(f>>p[0]>>p[1]>>p[2]>>p[3]>>p[4]){bool shortrel=false;for(auto r:r3)if(ev(r,p)==0){shortrel=true;break;}if(!shortrel){ids<<i++<<" -2\n";no3++;continue;}
 R a{},b{};int rk=0;for(auto r:rr){if(ev(r,p))continue;if(!rk){a=r;rk=1;}else if(rk==1&&key(wedge(a,r))){b=r;rk=2;}else if(rk==2&&independent3(a,b,r)){rk=3;break;}}assert(rk>0);if(rk==3){ids<<i++<<" -1\n";three++;continue;}
 uint64_t k=rk==1?rank1key(a):rank2key(a,b);auto key=make_pair(rk,k);if(!idx.count(key)){int id=idx.size();idx[key]=id;n.push_back(0);rank.push_back(rk);if(rk==1){auto q=proj1(a);for(auto x:q)qs<<(int64_t)x[0]+10000LL*x[1]+100000000LL*x[2]<<" ";}else{auto q=project(a,b);for(auto x:q)qs<<x[0]+100000LL*x[1]<<" ";}qs<<"\n";}int id=idx[key];n[id]++;ids<<i++<<" "<<id<<"\n";}
 ofstream c(pre+"_counts.txt");int a=0,b=0;for(int j=0;j<(int)n.size();j++){c<<j<<" "<<rank[j]<<" "<<n[j]<<"\n";if(rank[j]==1)a++;else b++;}cerr<<"groups "<<a<<" rank1 "<<b<<" rank2; scalar "<<accumulate(n.begin(),n.end(),0)<<" ungrouped "<<three<<" no mass3 "<<no3<<endl;assert(a==6&&b==370&&accumulate(n.begin(),n.end(),0)==44711&&three==10366&&no3==151935);
}
