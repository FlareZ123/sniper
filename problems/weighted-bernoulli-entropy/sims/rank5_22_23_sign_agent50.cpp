#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <fstream>
#include <map>
#include <set>
#include <numeric>
#include <cstdint>
#include <cassert>
using namespace std;
constexpr int R=5,T=121;using A=array<int,R>;using I=long long;using U=__uint128_t;
I C[64][64]{},E[64]{};int pc[32],activity[32],N;I base[32];vector<A> types;vector<int>axes;
A canon(A a){for(int x:a)if(x){if(x<0)for(int&z:a)z=-z;return a;}return a;}
int idx(A a){return find(types.begin(),types.end(),canon(a))-types.begin();}
int dot(A a,A b){return inner_product(a.begin(),a.end(),b.begin(),0);}
int det(array<A,R> M){int sign=1,prev=1;for(int k=0;k<R-1;k++){int i=k;while(i<R&&!M[i][k])i++;if(i==R)return 0;if(i!=k)swap(M[i],M[k]),sign=-sign;int p=M[k][k];for(i=k+1;i<R;i++)for(int j=k+1;j<R;j++){int z=p*M[i][j]-M[i][k]*M[k][j];assert(z%prev==0);M[i][j]=z/prev;}for(i=k+1;i<R;i++)M[i][k]=0;prev=p;}return sign*M[R-1][R-1];}
array<int,T>cnt{};
struct Rel{int m;vector<int>supp;};
struct SignedModel{vector<Rel>rs;bool init(U mask){vector<int>ts;for(int i=0;i<T;i++)if(mask>>i&1)ts.push_back(i);if(ts.size()<R)return false;vector<int>p(R);iota(p.begin(),p.end(),0);array<A,R>cs;int D=0;while(true){for(int j=0;j<R;j++)cs[j]=types[ts[p[j]]];if((D=det(cs)))break;int j=R-1;while(j>=0&&p[j]==(int)ts.size()-R+j)j--;if(j<0)return false;p[j]++;for(int k=j+1;k<R;k++)p[k]=p[k-1]+1;}
 array<A,R>M{};for(int i=0;i<R;i++)for(int j=0;j<R;j++)M[i][j]=cs[j][i];assert(det(M)==D);
 for(A z:types){A x{};for(int j=0;j<R;j++){auto B=M;B[j]=z;x[j]=det(B);}vector<int>supp;bool ok=true;for(int i:ts){int t=dot(x,types[i]);if(t!=0&&t!=D&&t!=-D){ok=false;break;}if(t)supp.push_back(i);}if(ok){assert(!supp.empty());int m=0;for(int i=0;i<R;i++)if(x[i])m|=1<<i;assert(m);rs.push_back({m,move(supp)});}}
 assert(rs.size()>=R&&rs.size()<=T);return true;}
 I cost(){I v[32]{},sum=0;vector<pair<int,int>>hs;hs.reserve(rs.size());for(auto&r:rs){int h=0;for(int t:r.supp)h+=cnt[t];if(h<2)return -1;assert(C[N][h]);v[r.m]+=C[N][h];sum+=C[N][h];hs.push_back({r.m,h});}if(sum<=N*1000000LL)return sum;
 for(int i=0;i<R;i++)for(int s=0;s<32;s++)if(s>>i&1)v[s]+=v[s^(1<<i)];I best=sum;for(int s=1;s<31;s++)best=min(best,base[s]+sum-v[s]);if(best<=N*1000000LL)return best;
 I dp[32]{};for(int s=1;s<32;s++){int m=activity[s];dp[s]=base[s];if(m<5)continue;I z[32]{};for(auto [k,h]:hs)if((k&s)==k){assert(h<=m&&C[m][h]);z[k]+=C[m][h];}for(int i=0;i<R;i++)if(s>>i&1)for(int q=s;;q=(q-1)&s){if(q>>i&1)z[q]+=z[q^(1<<i)];if(!q)break;}dp[s]=min(dp[s],z[s]);for(int q=(s-1)&s;q;q=(q-1)&s)dp[s]=min(dp[s],dp[q]+z[s]-z[q]);}return min(best,dp[31]);}
};
vector<int> masks;vector<int> variants[32];int multiplicity[32]{},a[5];I profiles=0,all_signs=0,invalid=0,passed=0,failed=0,maxbound=0;vector<array<int,T>> signs;map<U,SignedModel>cache;set<U>badsets;
void rec_mask(int i,U mask,unsigned stab);
void rec_var(int i,int j,int rem,U mask,unsigned stab){auto&v=variants[masks[i]];if(j+1==(int)v.size()){int t=v[j];cnt[t]=rem;unsigned next=stab;for(unsigned q=stab;q;q&=q-1){int k=__builtin_ctz(q);for(int u:v){int diff=cnt[u]-cnt[signs[k][u]];if(diff<0){next=0;break;}if(diff>0){next&=~(1u<<k);break;}}if(!next)break;}if(next)rec_mask(i+1,mask|(rem?U(1)<<t:0),next);cnt[t]=0;return;}int t=v[j];for(int c=0;c<=rem;c++){cnt[t]=c;rec_var(i,j+1,rem-c,mask|(c?U(1)<<t:0),stab);}cnt[t]=0;}
void rec_mask(int i,U mask,unsigned stab){if(i==(int)masks.size()){all_signs++;if(badsets.count(mask)){invalid++;return;}auto it=cache.find(mask);if(it==cache.end()){SignedModel M;if(!M.init(mask)){badsets.insert(mask);invalid++;return;}it=cache.emplace(mask,move(M)).first;}I c=it->second.cost();if(c<0){invalid++;return;}maxbound=max(maxbound,c);if(c<=1000000LL*N)passed++;else{failed++;cout<<"FAIL "<<N;for(int x:cnt)cout<<' '<<x;cout<<" cost "<<c<<endl;}return;}int m=masks[i];if(!multiplicity[m])rec_mask(i+1,mask,stab);else rec_var(i,0,multiplicity[m],mask,stab);}
int main(int argc,char**argv){assert(argc==3);N=atoi(argv[1]);ifstream f("/tmp/curvature_cost.txt");int n,h,d;I c;while(f>>n>>h>>d>>c)C[n][h]=max(C[n][h],c);I sp[]={9985922,9940397,9213479,7778887,6688648,5199753,3832210,3369940,2914143,2543866,2194499,2021541};I r3[]={2267582,1931823,1658574,1380413,1255499};for(n=5;n<=25;n++){if(n<=8)E[n]=4000000;else if(n<=13)E[n]=1000000LL*n;else{I short3=n>=17&&n<=21?r3[n-17]:3000000;E[n]=max({4000000LL,sp[n-14],3000000LL+16*C[n][8], n<=21?short3+22*C[n][8]:0LL});}}for(int i=0;i<32;i++)pc[i]=__builtin_popcount((unsigned)i);for(int code=0;code<243;code++){int z=code;A a{};for(int&x:a)x=z%3-1,z/=3;if(a!=A{}&&canon(a)==a)types.push_back(a);}sort(types.begin(),types.end());assert(types.size()==T);axes.resize(R);for(int i=0;i<T;i++){int m=0;for(int j=0;j<R;j++)if(types[i][j])m|=1<<j;if(pc[m]==1)axes[__builtin_ctz((unsigned)m)]=i;else variants[m].push_back(i);}for(int i=1;i<32;i++)if(pc[i]>=2)masks.push_back(i);sort(masks.begin(),masks.end(),[](int a,int b){return pc[a]!=pc[b]?pc[a]>pc[b]:a<b;});for(int s=0;s<16;s++){array<int,T>p{};for(int i=0;i<T;i++){A a=types[i];for(int j=0;j<R;j++)if(s>>j&1)a[j]=-a[j];p[i]=idx(a);}signs.push_back(p);}
 ifstream in(argv[2]);assert(in);while(in>>n){assert(n==N);U mask=0;cnt.fill(0);int num=0;for(int j=0;j<R;j++){in>>a[j];cnt[axes[j]]=a[j];num+=a[j];if(a[j])mask|=U(1)<<axes[j];multiplicity[1<<j]=a[j];}for(int m:masks){in>>multiplicity[m];num+=multiplicity[m];}I old;in>>old;assert(num==N&&in);bool valid=true;for(int s=1;s<32;s++){int m=0;for(int j=1;j<32;j++)if(j&s)m+=multiplicity[j];activity[s]=m;int r=pc[s];if(m<=r)valid=false;base[s]=r<=3?r*1000000LL:r==4?(m>=23?4000000:E[m]):(1LL<<60);}if(!valid)continue;
 profiles++;cache.clear();badsets.clear();rec_mask(0,mask,65535u);if(profiles%500==0)cerr<<"profiles "<<profiles<<" signs "<<all_signs<<" passed "<<passed<<" failed "<<failed<<endl;}assert(all_signs==invalid+passed+failed);cout<<"N "<<N<<" profiles "<<profiles<<" signs "<<all_signs<<" invalid "<<invalid<<" passed "<<passed<<" failed "<<failed<<" maxbound "<<maxbound<<endl;}
