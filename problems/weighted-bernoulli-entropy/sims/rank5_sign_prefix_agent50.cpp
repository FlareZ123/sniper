#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <fstream>
#include <unordered_map>
#include <memory>
#include <numeric>
#include <cstdint>
#include <cassert>
using namespace std;
constexpr int R=5,T=121;using A=array<int,R>;using I=long long;using U=__uint128_t;
const U ALL=(U(1)<<T)-1;
I C[64][64]{},E[64]{};int pc[32],activity[32],rowmax[32],N;I LIMIT;I base[32];vector<A> types;vector<int>axes,priority;
A canon(A a){for(int x:a)if(x){if(x<0)for(int&z:a)z=-z;return a;}return a;}
int idx(A a){return find(types.begin(),types.end(),canon(a))-types.begin();}
int dot(A a,A b){return inner_product(a.begin(),a.end(),b.begin(),0);}
int det(array<A,R> M){int sign=1,prev=1;for(int k=0;k<R-1;k++){int i=k;while(i<R&&!M[i][k])i++;if(i==R)return 0;if(i!=k)swap(M[i],M[k]),sign=-sign;int p=M[k][k];for(i=k+1;i<R;i++)for(int j=k+1;j<R;j++){int z=p*M[i][j]-M[i][k]*M[k][j];assert(z%prev==0);M[i][j]=z/prev;}for(i=k+1;i<R;i++)M[i][k]=0;prev=p;}return sign*M[R-1][R-1];}
int ctz(U x){uint64_t lo=x;return lo?__builtin_ctzll(lo):64+__builtin_ctzll(uint64_t(x>>64));}
int inv[257];
int mod(int x){x%=257;if(x<0)x+=257;return x;}
struct PivotModel{array<U,T> allow{},nz{};array<U,T> supports{};array<int,T> cm{};void init(array<int,R> p){array<A,R> M{};for(int i=0;i<R;i++)M[i]=types[p[i]];int D=det(M);assert(D);array<A,R> cof{};
 for(int j=0;j<R;j++)for(int i=0;i<R;i++){auto B=M;for(int k=0;k<R;k++)B[k][j]=(k==i);cof[j][i]=det(B);}for(int k=0;k<T;k++){A x{};for(int i=0;i<R;i++){x[i]=dot(cof[i],types[k]);if(x[i])cm[k]|=1<<i;}assert(cm[k]);for(int i=0;i<R;i++)assert(dot(M[i],x)==D*types[k][i]);for(int t=0;t<T;t++){int y=dot(x,types[t]);if(y==0||y==D||y==-D){allow[t]|=U(1)<<k;if(y){nz[t]|=U(1)<<k;supports[k]|=U(1)<<t;}}}}}
};
struct HashU{size_t operator()(U x)const{uint64_t a=x,b=x>>64;return a*0x9e3779b97f4a7c15ULL ^ (b*0xc2b2ae3d27d4eb4fULL+(a>>19));}};
struct Model{PivotModel*p=nullptr;U valid=0;};
unordered_map<uint64_t,unique_ptr<PivotModel>> pivcache;unordered_map<U,Model,HashU> cache;
Model init(U mask){array<A,R> echelon{};array<int,R> ids{};int rank=0;
 for(int t:priority)if(mask>>t&1){A v=types[t];for(int i=0;i<R;i++){v[i]=mod(v[i]);}for(int i=0;i<R;i++)if(v[i]){if(echelon[i][i]){int z=v[i];for(int j=i;j<R;j++)v[j]=mod(v[j]-z*echelon[i][j]);}else{int k=inv[v[i]];for(int j=i;j<R;j++)v[j]=mod(v[j]*k);echelon[i]=v;ids[rank++]=t;break;}}if(rank==R)break;}
 if(rank<R)return {};
 uint64_t key=0;for(int t:ids)key=(key<<7)|t;auto it=pivcache.find(key);if(it==pivcache.end()){auto p=make_unique<PivotModel>();p->init(ids);it=pivcache.emplace(key,move(p)).first;}auto*p=it->second.get();U valid=ALL;for(U u=mask;u;u&=u-1)valid&=p->allow[ctz(u)];assert(__builtin_popcountll(uint64_t(valid))+__builtin_popcountll(uint64_t(valid>>64))>=R);return {p,valid};}
array<int,T>cnt{};
I cost(const Model&M,U mask){if(!M.p)return -1;I v[32]{},sum=0;int hs[121],ms[121],len=0;for(U u=M.valid;u;u&=u-1){int k=ctz(u),h=0,m=M.p->cm[k];for(U t=M.p->supports[k]&mask;t;t&=t-1)h+=cnt[ctz(t)];if(h<2||h<rowmax[m])return -1;assert(C[N][h]);v[m]+=C[N][h];sum+=C[N][h];hs[len]=h;ms[len++]=m;}if(sum<=LIMIT)return sum;
 for(int i=0;i<R;i++)for(int s=0;s<32;s++)if(s>>i&1)v[s]+=v[s^(1<<i)];I best=sum;for(int s=1;s<31;s++)best=min(best,base[s]+sum-v[s]);if(best<=LIMIT)return best;
 I dp[32]{};for(int s=1;s<32;s++){int m=activity[s];dp[s]=base[s];if(m<5)continue;I z[32]{};for(int j=0;j<len;j++){int k=ms[j],h=hs[j];if((k&s)==k){assert(h<=m&&C[m][h]);z[k]+=C[m][h];}}for(int i=0;i<R;i++)if(s>>i&1)for(int q=s;;q=(q-1)&s){if(q>>i&1)z[q]+=z[q^(1<<i)];if(!q)break;}dp[s]=min(dp[s],z[s]);for(int q=(s-1)&s;q;q=(q-1)&s)dp[s]=min(dp[s],dp[q]+z[s]-z[q]);}return min(best,dp[31]);}
vector<int> masks;vector<int> variants[32];int multiplicity[32]{},a[5];I profiles=0,all_signs=0,invalid=0,passed=0,failed=0,maxbound=0,prefixes=0,checks=0,certified=0;vector<array<int,T>> signs;
void rec_mask(int i,U mask,unsigned stab);
void rec_var(int i,int j,int rem,U mask,unsigned stab){auto&v=variants[masks[i]];if(j+1==(int)v.size()){int t=v[j];cnt[t]=rem;unsigned next=stab;for(unsigned q=stab;q;q&=q-1){int k=__builtin_ctz(q);for(int u:v){int diff=cnt[u]-cnt[signs[k][u]];if(diff<0){next=0;break;}if(diff>0){next&=~(1u<<k);break;}}if(!next)break;}if(next)rec_mask(i+1,mask|(rem?U(1)<<t:0),next);cnt[t]=0;return;}int t=v[j];for(int c=0;c<=rem;c++){cnt[t]=c;rec_var(i,j+1,rem-c,mask|(c?U(1)<<t:0),stab);}cnt[t]=0;}
const Model& model(U mask){auto it=cache.find(mask);if(it==cache.end()){if(cache.size()>=1000000)cache.clear();it=cache.emplace(mask,init(mask)).first;}return it->second;}
I prefix_cost(int i,U mask,const Model&M){if(!M.p)return LIMIT+1;U valid=M.valid;U forced[32]{},possible[32]{};for(int j=i;j<(int)masks.size();j++){int m=masks[j];if(!multiplicity[m])continue;U allowed=0,zero=0,nz=0;for(int t:variants[m]){allowed|=M.p->allow[t];zero|=M.p->allow[t]&~M.p->nz[t];nz|=M.p->nz[t];}valid&=allowed;forced[j]=allowed&~zero;possible[j]=nz;}I v[32]{},sum=0;for(U u=valid;u;u&=u-1){int k=ctz(u),h=0,m=M.p->cm[k];for(U t=M.p->supports[k]&mask;t;t&=t-1)h+=cnt[ctz(t)];int hi=h;for(int j=i;j<(int)masks.size();j++){if(forced[j]>>k&1)h+=multiplicity[masks[j]];if(possible[j]>>k&1)hi+=multiplicity[masks[j]];}h=max({h,2,rowmax[m]});if(hi<h)continue;assert(h<=N&&C[N][h]);v[m]+=C[N][h];sum+=C[N][h];}if(sum<=LIMIT)return sum;for(int j=0;j<R;j++)for(int s=0;s<32;s++)if(s>>j&1)v[s]+=v[s^(1<<j)];I best=sum;for(int s=1;s<31;s++)best=min(best,base[s]+sum-v[s]);return best;}
void rec_mask(int i,U mask,unsigned stab){while(i<(int)masks.size()&&!multiplicity[masks[i]])i++;const Model&M=model(mask);if(i==(int)masks.size()){all_signs++;I c=cost(M,mask);if(c<0){invalid++;return;}maxbound=max(maxbound,c);if(c<=LIMIT)passed++;else{failed++;cout<<"FAIL "<<N;for(int x:cnt)cout<<' '<<x;cout<<" cost "<<c<<endl;}return;}if(M.p){checks++;I c=prefix_cost(i,mask,M);if(c<=LIMIT){prefixes++;maxbound=max(maxbound,c);return;}}rec_var(i,0,multiplicity[masks[i]],mask,stab);}
int main(int argc,char**argv){assert(argc==3||argc==4);N=atoi(argv[1]);LIMIT=argc==4?atoll(argv[3]):N*1000000LL;ifstream f("/tmp/curvature_cost.txt");int n,h,d;I c;while(f>>n>>h>>d>>c)C[n][h]=max(C[n][h],c);I sp[]={9985922,9940397,9213479,7778887,6688648,5199753,3832210,3369940,2914143,2543866,2194499,2021541};I r3[]={2267582,1931823,1658574,1380413,1255499};for(n=5;n<=25;n++){if(n<=8)E[n]=4000000;else if(n<=11)E[n]=1000000LL*n;else if(n<=13)E[n]=11000000;else{I short3=n>=17&&n<=21?r3[n-17]:3000000;E[n]=max({4000000LL,sp[n-14],3000000LL+16*C[n][8], n<=21?short3+22*C[n][8]:0LL});}}for(int i=0;i<32;i++)pc[i]=__builtin_popcount((unsigned)i);for(int code=0;code<243;code++){int z=code;A a{};for(int&x:a)x=z%3-1,z/=3;if(a!=A{}&&canon(a)==a)types.push_back(a);}sort(types.begin(),types.end());assert(types.size()==T);axes.resize(R);for(int i=0;i<T;i++){int m=0;for(int j=0;j<R;j++)if(types[i][j])m|=1<<j;if(pc[m]==1)axes[__builtin_ctz((unsigned)m)]=i;else variants[m].push_back(i);}for(int i=1;i<32;i++)if(pc[i]>=2)masks.push_back(i);sort(masks.begin(),masks.end(),[](int a,int b){return pc[a]!=pc[b]?pc[a]>pc[b]:a<b;});for(int s=0;s<16;s++){array<int,T>p{};for(int i=0;i<T;i++){A a=types[i];for(int j=0;j<R;j++)if(s>>j&1)a[j]=-a[j];p[i]=idx(a);}signs.push_back(p);}for(int i=1;i<257;i++)for(int j=1;j<257;j++)if(i*j%257==1){inv[i]=j;break;}for(int i=0;i<T;i++)priority.push_back(i);sort(priority.begin(),priority.end(),[](int a,int b){int x=count_if(types[a].begin(),types[a].end(),[](int z){return z!=0;}),y=count_if(types[b].begin(),types[b].end(),[](int z){return z!=0;});return x!=y?x<y:a<b;});
 ifstream in(argv[2]);assert(in);while(in>>n){assert(n==N);U mask=0;cnt.fill(0);int num=0;for(int j=0;j<R;j++){in>>a[j];cnt[axes[j]]=a[j];num+=a[j];if(a[j])mask|=U(1)<<axes[j];multiplicity[1<<j]=a[j];}for(int m:masks){in>>multiplicity[m];num+=multiplicity[m];}I old;in>>old;assert(num==N&&in);bool valid=true;for(int s=1;s<32;s++){int m=0;for(int j=1;j<32;j++)if(j&s)m+=multiplicity[j];activity[s]=m;int r=pc[s];if(m<=r)valid=false;base[s]=r<=3?r*1000000LL:r==4?(m>=23?4000000:E[m]):(1LL<<60);}for(int s=1;s<32;s++){rowmax[s]=0;for(int i=0;i<R;i++)if(s>>i&1)rowmax[s]=max(rowmax[s],activity[1<<i]);}if(!valid)continue;
 profiles++;rec_mask(0,mask,65535u);if(profiles%500==0)cerr<<"profiles "<<profiles<<" signs "<<all_signs<<" passed "<<passed<<" failed "<<failed<<" pivots "<<pivcache.size()<<" cache "<<cache.size()<<endl;}assert(all_signs==invalid+passed+failed);cout<<"N "<<N<<" profiles "<<profiles<<" signs "<<all_signs<<" invalid "<<invalid<<" passed "<<passed<<" failed "<<failed<<" prefixchecks "<<checks<<" prefixpruned "<<prefixes<<" maxbound "<<maxbound<<endl;}
