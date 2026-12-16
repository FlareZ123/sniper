// Exact completion of the residual support-hypergraph profiles.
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
I C[64][64]{};vector<A> types;vector<int>axes;
A canon(A a){for(int x:a)if(x){if(x<0)for(int&z:a)z=-z;return a;}return a;}
int idx(A a){return find(types.begin(),types.end(),canon(a))-types.begin();}
int dot(A a,A b){return inner_product(a.begin(),a.end(),b.begin(),0);}
int det(array<A,R> M){int sign=1,prev=1;for(int k=0;k<R-1;k++){int i=k;while(i<R&&!M[i][k])i++;if(i==R)return 0;if(i!=k)swap(M[i],M[k]),sign=-sign;int p=M[k][k];for(i=k+1;i<R;i++)for(int j=k+1;j<R;j++){int z=p*M[i][j]-M[i][k]*M[k][j];assert(z%prev==0);M[i][j]=z/prev;}for(i=k+1;i<R;i++)M[i][k]=0;prev=p;}return sign*M[R-1][R-1];}
array<int,T>cnt{};
struct Rel{A x;vector<int>supp;};
struct SignedModel{vector<Rel>rs;bool init(U mask){vector<int>ts;for(int i=0;i<T;i++)if(mask>>i&1)ts.push_back(i);if(ts.size()<R)return false;vector<int>p(R);iota(p.begin(),p.end(),0);array<A,R>cs;int D=0;while(true){for(int j=0;j<R;j++)cs[j]=types[ts[p[j]]];if((D=det(cs)))break;int j=R-1;while(j>=0&&p[j]==(int)ts.size()-R+j)j--;if(j<0)return false;p[j]++;for(int k=j+1;k<R;k++)p[k]=p[k-1]+1;}
 array<A,R>M{};for(int i=0;i<R;i++)for(int j=0;j<R;j++)M[i][j]=cs[j][i];assert(det(M)==D);
 for(A z:types){A x{};for(int j=0;j<R;j++){auto B=M;B[j]=z;x[j]=det(B);}vector<int>supp;bool ok=true;for(int i:ts){int t=dot(x,types[i]);if(t!=0&&t!=D&&t!=-D){ok=false;break;}if(t)supp.push_back(i);}if(ok){assert(!supp.empty());rs.push_back({x,move(supp)});}}
 assert(rs.size()>=R&&rs.size()<=T);return true;}
 I cost(int n,int privateMask){I v[32]{},sum=0;for(auto&r:rs){int h=0;for(int t:r.supp)h+=cnt[t];if(h<2)return -1;int m=0;for(int j=0;j<R;j++)if(r.x[j])m|=1<<j;assert(C[n][h]);v[m]+=C[n][h];sum+=C[n][h];}I best=sum;int B[5]={0,1,2,3,14};for(int Q=privateMask;Q;Q=(Q-1)&privateMask){I z=1000000LL*B[R-__builtin_popcount((unsigned)Q)];for(int J=1;J<32;J++)if(J&Q)z+=v[J];best=min(best,z);}return best;}
};
vector<int> masks;vector<int> variants[32];int multiplicity[32]{},privateMask=0,N=25;I profiles=0,all_signs=0,noncanon=0,invalid=0,passed=0,failed=0,maxbound=0;vector<array<int,T>> signs;map<U,SignedModel>cache;set<U>badsets;
bool canon_sign(){for(auto&p:signs)for(int i=0;i<T;i++){int d=cnt[i]-cnt[p[i]];if(d<0)return false;if(d>0)break;}return true;}
void leaf_sign(U mask){all_signs++;if(!canon_sign()){noncanon++;return;}if(badsets.count(mask)){invalid++;return;}auto it=cache.find(mask);if(it==cache.end()){SignedModel M;if(!M.init(mask)){badsets.insert(mask);invalid++;return;}it=cache.emplace(mask,move(M)).first;}I c=it->second.cost(N,privateMask);if(c<0){invalid++;return;}maxbound=max(maxbound,c);if(c<=1000000LL*N)passed++;else{failed++;cout<<"FAIL "<<N;for(int x:cnt)cout<<' '<<x;cout<<" cost "<<c<<endl;}}
// Stabilizer recursion: maximize each support's multiplicity vector under
// the sign changes stabilizing all preceding supports.
void rec_mask(int i,U mask,unsigned stab);
void rec_var(int i,int j,int rem,U mask,unsigned stab){auto&v=variants[masks[i]];if(j+1==(int)v.size()){int t=v[j];cnt[t]=rem;unsigned next=stab;for(unsigned q=stab;q;q&=q-1){int k=__builtin_ctz(q);for(int u:v){int diff=cnt[u]-cnt[signs[k][u]];if(diff<0){next=0;break;}if(diff>0){next&=~(1u<<k);break;}}if(!next)break;}if(next)rec_mask(i+1,mask|(rem?U(1)<<t:0),next);cnt[t]=0;return;}int t=v[j];for(int c=0;c<=rem;c++){cnt[t]=c;rec_var(i,j+1,rem-c,mask|(c?U(1)<<t:0),stab);}cnt[t]=0;}
void rec_mask(int i,U mask,unsigned stab){if(i==(int)masks.size()){all_signs++;if(badsets.count(mask)){invalid++;return;}auto it=cache.find(mask);if(it==cache.end()){SignedModel M;if(!M.init(mask)){badsets.insert(mask);invalid++;return;}it=cache.emplace(mask,move(M)).first;}I c=it->second.cost(N,privateMask);if(c<0){invalid++;return;}maxbound=max(maxbound,c);if(c<=1000000LL*N)passed++;else{failed++;cout<<"FAIL "<<N;for(int x:cnt)cout<<' '<<x;cout<<" cost "<<c<<endl;}return;}int m=masks[i];if(!multiplicity[m])rec_mask(i+1,mask,stab);else rec_var(i,0,multiplicity[m],mask,stab);}
int main(int argc,char**argv){assert(argc==3);N=atoi(argv[1]);ifstream f("/tmp/curvature_cost.txt");int n,h,d;I c;while(f>>n>>h>>d>>c)C[n][h]=max(C[n][h],c);for(int h=2;h<=N;h++)assert(C[N][h]);for(int code=0;code<243;code++){int z=code;A a{};for(int&x:a)x=z%3-1,z/=3;if(a!=A{}&&canon(a)==a)types.push_back(a);}sort(types.begin(),types.end());assert(types.size()==T);axes.resize(R);for(int i=0;i<T;i++){int m=0;for(int j=0;j<R;j++)if(types[i][j])m|=1<<j;if(__builtin_popcount((unsigned)m)==1)axes[__builtin_ctz((unsigned)m)]=i;else variants[m].push_back(i);}for(int i=1;i<32;i++)if(__builtin_popcount((unsigned)i)>=2)masks.push_back(i);sort(masks.begin(),masks.end(),[](int a,int b){int x=__builtin_popcount((unsigned)a),y=__builtin_popcount((unsigned)b);return x!=y?x>y:a<b;});for(int s=0;s<16;s++){array<int,T>p{};for(int i=0;i<T;i++){A a=types[i];for(int j=0;j<R;j++)if(s>>j&1)a[j]=-a[j];p[i]=idx(a);}signs.push_back(p);}
 ifstream in(argv[2]);assert(in);while(in>>n){assert(n==N);U mask=0;privateMask=0;cnt.fill(0);int num=0;for(int j=0;j<R;j++){int a;in>>a;cnt[axes[j]]=a;num+=a;if(a)mask|=U(1)<<axes[j],privateMask|=1<<j;}for(int m:masks){in>>multiplicity[m];num+=multiplicity[m];}I old;in>>old;assert(num==N&&in);
 array<int,5> pa{};for(int j=0;j<R;j++)pa[j]=cnt[axes[j]];array<int,5> p={0,1,2,3,4};bool canonical=true;do{bool ok=true;for(int j=0;j<R;j++)if(pa[j]!=pa[p[j]])ok=false;if(!ok)continue;for(int m:masks){int z=0;for(int j=0;j<R;j++)if(m>>j&1)z|=1<<p[j];if(multiplicity[m]!=multiplicity[z]){if(multiplicity[m]<multiplicity[z])canonical=false;break;}}if(!canonical)break;}while(next_permutation(p.begin(),p.end()));if(!canonical)continue;
 profiles++;cache.clear();badsets.clear();rec_mask(0,mask,65535u);if(profiles%500==0)cerr<<"profiles "<<profiles<<" signs "<<all_signs<<" passed "<<passed<<" failed "<<failed<<endl;}assert(all_signs==noncanon+invalid+passed+failed);cout<<"N "<<N<<" profiles "<<profiles<<" signs "<<all_signs<<" noncanon "<<noncanon<<" invalid "<<invalid<<" passed "<<passed<<" failed "<<failed<<" maxbound "<<maxbound<<endl;assert(!failed);}
