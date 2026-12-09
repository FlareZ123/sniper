// Exact mixed concurrent split-wing census with at most six coincident unordered pairs.
#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <map>
#include <set>
#include <unordered_map>
#include <cstdint>
#include <tuple>
#include <cstdlib>
using namespace std;
constexpr int p=17;int inv[p],pw[p][17],m;
struct Root {array<int,3> a{};int cost=0,e2=0,e3=0;};
vector<Root> roots;vector<int> by2[p];int by23[p][p];
using A8=array<int,8>;using Key=array<unsigned char,27>;
struct KeyHash{size_t operator()(const Key& k)const{size_t h=0;for(int x:k)h=h*31+x;return h;}};
struct Profile {A8 idx{};int cost=0;vector<pair<int,int>> branches;array<array<int,8>,8> co{};};
struct Class {A8 ts{};int M[5][8][8]{};int Li[8][8]{};vector<Profile> prof;};
int dot(const int *v,const int *w,int n){int a=0;for(int i=0;i<n;i++)a+=v[i]*w[i];return a%p;}
void prepare(Class& c,int sign){int n=0;for(int s=1;s<p;s++)if(pw[s][8]==sign)c.ts[n++]=s;assert(n==8);
 for(int k=2;k<=4;k++)for(int l=0;l<8;l++)for(int i=0;i<k;i++){int a=1;for(int j=0;j<k;j++)if(i!=j)a=a*((c.ts[l]-c.ts[j]+p)%p)*inv[(c.ts[i]-c.ts[j]+p)%p]%p;c.M[k][l][i]=a;}
 for(int i=0;i<8;i++){int a=1,co[8]={1},d=0;for(int j=0;j<8;j++)if(i!=j){for(int k=d+1;k>=0;k--)co[k]=((k?co[k-1]:0)+co[k]*(p-c.ts[j]))%p;d++;a=a*((c.ts[i]-c.ts[j]+p)%p)%p;}for(int k=0;k<8;k++)c.Li[k][i]=co[k]*inv[a]%p;}
}
void add(Class& c,A8& ix,int C){Profile f;f.idx=ix;f.cost=C;f.co[0][0]=m;
 for(int j=1;j<=7;j++){int vals[8]{};for(int s=0;s<8;s++)for(int a=0;a<m;a++)vals[s]=(vals[s]+pw[roots[ix[s]].a[a]][j])%p;for(int k=0;k<8;k++){f.co[j][k]=dot(vals,c.Li[k],8);assert(k<=j||f.co[j][k]==0);}}
 for(int a=0;a<m;a++)for(int b=0;b<m;b++){int v=roots[ix[0]].a[a],w=roots[ix[1]].a[b];int B=(w-v+p)*inv[(c.ts[1]-c.ts[0]+p)%p]%p,A=(v-B*c.ts[0]%p+p)%p;bool ok=true;for(int s=0;s<8;s++){int y=(A+B*c.ts[s])%p;if(find(roots[ix[s]].a.begin(),roots[ix[s]].a.begin()+m,y)==roots[ix[s]].a.begin()+m){ok=false;break;}}if(ok)f.branches.push_back({A,B});}
 sort(f.branches.begin(),f.branches.end());f.branches.erase(unique(f.branches.begin(),f.branches.end()),f.branches.end());c.prof.push_back(move(f));}
void rec3(Class& c,A8& e2,A8& e3,A8& ix,int j,int C){if(j==4){int cost=C;for(int s=4;s<8;s++){e3[s]=dot(e3.data(),c.M[4][s],4);int i=by23[e2[s]][e3[s]];if(i<0)return;ix[s]=i;cost+=roots[i].cost;if(cost>6)return;}add(c,ix,cost);return;}for(int i:by2[e2[j]]){int nc=C+roots[i].cost;if(nc>6)continue;ix[j]=i;e3[j]=roots[i].e3;rec3(c,e2,e3,ix,j+1,nc);}}
void build(Class& c){A8 e2{},e3{},ix{};for(int a=0;a<p;a++)if(!by2[a].empty())for(int b=0;b<p;b++)if(!by2[b].empty())for(int d=0;d<p;d++)if(!by2[d].empty()){
 e2[0]=a;e2[1]=b;e2[2]=d;bool ok=true;for(int s=3;s<8;s++){e2[s]=dot(e2.data(),c.M[3][s],3);if(by2[e2[s]].empty()){ok=false;break;}}if(!ok)continue;
 if(m==2){int C=0;for(int s=0;s<8;s++){ix[s]=by2[e2[s]][0];C+=roots[ix[s]].cost;}if(C<=6)add(c,ix,C);}else rec3(c,e2,e3,ix,0,0);
 }}
int bin[8][8];
Key key(const Profile& f,int a,int b){Key out{};int off=0;for(int j=2;j<=7;j++){int vals[7]{};for(int k=0;k<=j;k++){int n=j-k;for(int ell=0;ell<=n;ell++){int z=bin[j][k]*bin[n][ell]*pw[a][n-ell]*pw[b][ell]%p;if(!z)continue;for(int d=0;d<=k&&d+ell<j;d++)vals[d+ell]=(vals[d+ell]+z*f.co[k][d])%p;}}for(int k=0;k<j;k++)out[off++]=vals[k];}assert(off==27);return out;}
struct Sig {int cost=0,forbid=0,cone=0;array<int,17> val{};bool operator<(const Sig& s)const{return tie(cost,forbid,cone,val)<tie(s.cost,s.forbid,s.cone,s.val);}};
// A common affine branch without duplicates has forbidden mass sixteen unless its centre is present,
// which instead gives a full support line. For other common branches the intercept must be absent.
bool sig(Class& P,Class& M,const Profile& f,const Profile& g,int a,int b,Sig& q){
 q.cost=f.cost+g.cost;if(q.cost>6)return false;int bm=(p-b)%p;
 for(auto [A,B]:f.branches){int c=(A+a)%p,d=(B+b)%p;bool common=false;for(auto [E,F]:g.branches)if((E+a)%p==c&&(F+bm)%p==d){common=true;break;}if(!common)continue;
 bool dup=false;for(int s=0;s<8;s++){int y=(A+B*P.ts[s])%p;auto &rt=roots[f.idx[s]].a;if(count(rt.begin(),rt.begin()+m,y)>=2)dup=true;int E=(c-a+p)%p,F=(d-bm+p)%p;y=(E+F*M.ts[s])%p;auto &ru=roots[g.idx[s]].a;if(count(ru.begin(),ru.begin()+m,y)>=2)dup=true;}if(!dup)return false;q.forbid|=1<<c;
 }
 int sums[16]{};q.cone=1;for(int k=0;k<2;k++){Class& c=k?M:P;const Profile& h=k?g:f;int v=k?bm:b;array<int,3> sl{};for(int s=0;s<8;s++){array<int,3> rr{};for(int i=0;i<m;i++){int y=(roots[h.idx[s]].a[i]+a+v*c.ts[s])%p;rr[i]=y*inv[c.ts[s]]%p;for(int j=1;j<16;j++)if(j!=8)sums[j]=(sums[j]+pw[y][j])%p;}sort(rr.begin(),rr.begin()+m);if(s==0)sl=rr;else if(sl!=rr)q.cone=0;}}
 for(int x=0;x<p;x++){int y=0;for(int j=1;j<16;j++)if(j!=8)y=(y+sums[j]*pw[x][16-j])%p;q.val[x]=y;}
 return true;
}
int main(int argc,char**argv){assert(argc==2);m=atoi(argv[1]);assert(m==2||m==3);for(int i=1;i<p;i++)for(int j=1;j<p;j++)if(i*j%p==1)inv[i]=j;
 for(int i=0;i<p;i++){pw[i][0]=1;for(int j=1;j<=16;j++)pw[i][j]=pw[i][j-1]*i%p;}for(int i=0;i<8;i++){bin[i][0]=bin[i][i]=1;for(int j=1;j<i;j++)bin[i][j]=bin[i-1][j-1]+bin[i-1][j];}
 for(int i=0;i<p;i++)for(int j=0;j<p;j++)by23[i][j]=-1;
 for(int a=0;a<p;a++)for(int b=a;b<p;b++)for(int c=(m==3?b:0);c<(m==3?p:1);c++)if((a+b+c)%p==0){Root r;r.a={a,b,c};r.cost=(a==b)+(m==3?((a==c)+(b==c)):0);r.e2=(a*b+(m==3?a*c+b*c:0))%p;r.e3=(m==3?a*b*c%p:0);assert(by23[r.e2][r.e3]<0);int i=roots.size();roots.push_back(r);by2[r.e2].push_back(i);by23[r.e2][r.e3]=i;}
 Class P,M;prepare(P,1);prepare(M,16);build(P);build(M);cerr<<"m "<<m<<" profiles "<<P.prof.size()<<' '<<M.prof.size()<<endl;
 for(int C:{1,0}){set<Sig> all;long long paired=0,passing=0;for(int A=0;A<(C?17:2);A++){int a=A*inv[m]%p,b=C*inv[m]%p,bm=(p-b)%p;unordered_map<Key,vector<int>,KeyHash> ix;for(int i=0;i<(int)P.prof.size();i++)ix[key(P.prof[i],a,b)].push_back(i);
 for(const auto& g:M.prof){auto it=ix.find(key(g,a,bm));if(it==ix.end())continue;for(int i:it->second){const auto& f=P.prof[i];if(f.cost+g.cost>6)continue;paired++;Sig q;if(!sig(P,M,f,g,a,b,q))continue;passing++;all.insert(q);}}
 }
 cerr<<"m "<<m<<" C "<<C<<" paired "<<paired<<" after branch gap "<<passing<<" unique signatures "<<all.size()<<endl;
 for(const Sig& q:all){cout<<m<<' '<<C<<' '<<q.cost<<' '<<q.forbid<<' '<<q.cone;for(int v:q.val)cout<<' '<<v;cout<<'\n';}
 }
}
