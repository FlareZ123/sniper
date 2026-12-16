// Exact unsigned rank-five kernels in seven coordinates, by rank-four extension.
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <fstream>
#include <map>
#include <set>
#include <unordered_set>
#include <numeric>
#include <cstdint>
#include <cassert>
using namespace std;
constexpr int N=7;
using A=array<int,4>;using V=array<int,3>;using I=long long;
vector<A> types;vector<array<int,40>> perms;array<int,40>cnt{};vector<int>seq;
int weight(A a){return count_if(a.begin(),a.end(),[](int x){return x!=0;});}
A canon(A a){for(int x:a)if(x){if(x<0)for(int &z:a)z=-z;return a;}return a;}
int idx(A a){return find(types.begin(),types.end(),canon(a))-types.begin();}
int d3(int a,int b,int c,int d,int e,int f,int g,int h,int i){return a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g);}
A normal(A a,A b,A c){return {d3(a[1],a[2],a[3],b[1],b[2],b[3],c[1],c[2],c[3]),-d3(a[0],a[2],a[3],b[0],b[2],b[3],c[0],c[2],c[3]),d3(a[0],a[1],a[3],b[0],b[1],b[3],c[0],c[1],c[3]),-d3(a[0],a[1],a[2],b[0],b[1],b[2],c[0],c[1],c[2])};}
int det(A a,A b,A c,A d){auto v=normal(a,b,c);int z=0;for(int j=0;j<4;j++)z-=v[j]*d[j];return z;}
V cross(V a,V b){return {a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]};}
int dot(V a,V b){return inner_product(a.begin(),a.end(),b.begin(),0);}
int det3(V a,V b,V c){return dot(a,cross(b,c));}
template<size_t K>struct Hash{size_t operator()(const array<int,K>&v)const{uint64_t h=0x9e3779b97f4a7c15ULL;for(int x:v){h^=uint32_t(x)+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);}return h;}};
template<int D>using Key=array<int,1+N*D>;
template<int D>using Rows=array<array<int,D>,N>;
unordered_set<Key<3>,Hash<1+N*3>> parents;
unordered_set<Key<2>,Hash<1+N*2>> children;
vector<array<int,N>> zs;
I profiles=0,rankbad=0,zero=0,parentdups=0,extensions=0,childbad=0;
// Canonicalize rational kernel row configurations under GL(D,Q), row permutations and row signs.
// The minor accessor is alternating; all its nonzero values have one common scale.
template<int D,typename M>bool canonicalize(M minor,Key<D>& best){
 array<vector<int>,N> sig;int g=0;
 if constexpr(D==2){for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){int z=abs(minor(i,j,0));g=gcd(g,z);sig[i].push_back(z);sig[j].push_back(z);}}
 else {for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)for(int k=j+1;k<N;k++){int z=abs(minor(i,j,k));g=gcd(g,z);sig[i].push_back(z);sig[j].push_back(z);sig[k].push_back(z);}}
 assert(g>0);for(auto&s:sig){if(*max_element(s.begin(),s.end())==0)return false;sort(s.begin(),s.end());}
 array<int,N> label{};auto sorted=sig;sort(sorted.begin(),sorted.end());for(int i=0;i<N;i++)label[i]=lower_bound(sorted.begin(),sorted.end(),sig[i])-sorted.begin();
 array<int,D> opt;opt.fill(N);vector<array<int,D>> piv;
 for(int i=0;i<N;i++)for(int j=0;j<N;j++)if(i!=j&&label[i]<=label[j]){
  if constexpr(D==2){if(!minor(i,j,0))continue;array<int,D> l={label[i],label[j]};if(l<opt)opt=l,piv.clear();if(l==opt)piv.push_back({i,j});}
  else for(int k=0;k<N;k++)if(k!=i&&k!=j&&label[j]<=label[k]&&minor(i,j,k)){array<int,D> l={label[i],label[j],label[k]};if(l<opt)opt=l,piv.clear();if(l==opt)piv.push_back({i,j,k});}
 }
 assert(!piv.empty());bool have=false;
 for(auto p:piv){int den;if constexpr(D==2)den=minor(p[0],p[1],0);else den=minor(p[0],p[1],p[2]);int s=den>0?1:-1;den=abs(den)/g;Rows<D> row{};
  for(int i=0;i<N;i++){if constexpr(D==2)row[i]={s*minor(i,p[1],0)/g,s*minor(p[0],i,0)/g};else row[i]={s*minor(i,p[1],p[2])/g,s*minor(p[0],i,p[2])/g,s*minor(p[0],p[1],i)/g};}
  for(int b=0;b<(1<<(D-1));b++){auto q=row;for(auto&r:q){for(int j=1;j<D;j++)if(b>>(j-1)&1)r[j]=-r[j];for(int x:r)if(x){if(x<0)for(int&y:r)y=-y;break;}}sort(q.begin(),q.end());Key<D> key{};key[0]=den;int pos=1;for(auto r:q)for(int x:r)key[pos++]=x;if(!have||key<best)have=true,best=key;}
 }
 return true;
}
template<int D>Rows<D> getrows(const Key<D>&k){Rows<D> q{};int p=1;for(auto&r:q)for(int&x:r)x=k[p++];return q;}
void extend(const Key<3>&key){auto K=getrows<3>(key);set<V> cs;
 for(auto z:zs){V c{};for(int i=0;i<N;i++)for(int j=0;j<3;j++)c[j]+=z[i]*K[i][j];int g=gcd(gcd(abs(c[0]),abs(c[1])),abs(c[2]));if(!g)continue;for(int x:c)if(x){if(x<0)g=-g;break;}for(int&x:c)x/=g;cs.insert(c);}
 array<array<V,N>,N> cr{};for(int i=0;i<N;i++)for(int j=0;j<N;j++)cr[i][j]=cross(K[i],K[j]);
 for(auto c:cs){extensions++;int M[N][N]{};for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)M[i][j]=dot(c,cr[i][j]),M[j][i]=-M[i][j];Key<2> k;if(canonicalize<2>([&](int i,int j,int){return M[i][j];},k))children.insert(k);else childbad++;}
}
void leaf(){profiles++;array<A,N> col{};for(int i=0;i<N;i++)col[i]=types[seq[i]];array<int,4>p{};int D=0;
 for(int i=0;i<N&&!D;i++)for(int j=i+1;j<N&&!D;j++)for(int k=j+1;k<N&&!D;k++)for(int l=k+1;l<N&&!D;l++)if((D=det(col[i],col[j],col[k],col[l])))p={i,j,k,l};if(!D){rankbad++;return;}
 array<V,N>K{};int f=0;for(int i=0;i<N;i++)if(find(p.begin(),p.end(),i)==p.end()){K[i][f]=D;for(int j=0;j<4;j++){array<A,4> a={col[p[0]],col[p[1]],col[p[2]],col[p[3]]};a[j]=col[i];K[p[j]][f]=-det(a[0],a[1],a[2],a[3]);}f++;}assert(f==3);
 int M[N][N][N]{};for(int i=0;i<N;i++)for(int j=0;j<N;j++)for(int k=0;k<N;k++)M[i][j][k]=det3(K[i],K[j],K[k]);Key<3> key;
 if(!canonicalize<3>([&](int i,int j,int k){return M[i][j][k];},key)){zero++;return;}if(!parents.insert(key).second){parentdups++;return;}extend(key);
 if(parents.size()%10000==0)cerr<<"parents "<<parents.size()<<" children "<<children.size()<<" extensions "<<extensions<<endl;
}
bool canonical(){for(auto&p:perms){for(int i=0;i<40;i++){int diff=cnt[i]-cnt[p[i]];if(diff<0)return false;if(diff>0)break;}}return true;}
bool inactive=false;
void rec(int start){
 if(inactive){if(seq.size()>=4){int old=seq.size();while(seq.size()<N)seq.push_back(40);leaf();seq.resize(old);}if(seq.size()==N-1)return;}
 else if(seq.size()==N){leaf();return;}
 for(int t=start;t<40;t++){cnt[t]++;seq.push_back(t);if(canonical())rec(t);seq.pop_back();cnt[t]--;}
}
int main(int argc,char**argv){assert(argc==3);
 for(int i=-1;i<=1;i++)for(int j=-1;j<=1;j++)for(int k=-1;k<=1;k++)for(int l=-1;l<=1;l++){A a={i,j,k,l};if(a!=A{}&&canon(a)==a)types.push_back(a);}
 sort(types.begin(),types.end(),[](A a,A b){if(weight(a)!=weight(b))return weight(a)>weight(b);return a<b;});assert(types.size()==40);
 A p={0,1,2,3};do{for(int signs=0;signs<16;signs++){array<int,40>P{};for(int i=0;i<40;i++){A a;for(int j=0;j<4;j++)a[j]=types[i][p[j]]*((signs>>j&1)?-1:1);P[i]=idx(a);}if(find(perms.begin(),perms.end(),P)==perms.end())perms.push_back(P);}}while(next_permutation(p.begin(),p.end()));assert(perms.size()==192);types.push_back(A{});
 for(int x=0;x<2187;x++){int y=x;array<int,N>z{};for(int i=0;i<N;i++)z[i]=y%3-1,y/=3;int f=0;for(int a:z)if(a){f=a;break;}if(f==1)zs.push_back(z);}assert(zs.size()==1093);
 inactive=string(argv[1])=="inactive";
 if(inactive)rec(0);else{int k=atoi(argv[1]);assert(k==0||k==8||k==24||k==36);cnt[k]=1;seq.push_back(k);assert(canonical());rec(k);}
 cerr<<"profiles "<<profiles<<" rankbad "<<rankbad<<" zero "<<zero<<" parents "<<parents.size()<<" duplicates "<<parentdups<<" extensions "<<extensions<<" childbad "<<childbad<<" children "<<children.size()<<endl;
 ofstream out(argv[2]);assert(out);for(auto k:children){for(int x:k)out<<x<<' ';out<<'\n';}
}
