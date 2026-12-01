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
using A=array<int,4>;using I=long long;using U=uint64_t;
const I unit=1000000;
I C[41][41]{},CS[41][41][41]{};
vector<A> types;vector<array<int,40>> perms;
int weight(A a){return count_if(a.begin(),a.end(),[](int x){return x!=0;});}
A canon(A a){for(int x:a)if(x){if(x<0)for(int &z:a)z=-z;return a;}return a;}
int idx(A a){return find(types.begin(),types.end(),canon(a))-types.begin();}
int d3(int a,int b,int c,int d,int e,int f,int g,int h,int i){return a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g);}
A normal(A a,A b,A c){return {d3(a[1],a[2],a[3],b[1],b[2],b[3],c[1],c[2],c[3]),-d3(a[0],a[2],a[3],b[0],b[2],b[3],c[0],c[2],c[3]),d3(a[0],a[1],a[3],b[0],b[1],b[3],c[0],c[1],c[3]),-d3(a[0],a[1],a[2],b[0],b[1],b[2],c[0],c[1],c[2])};}
int dot(A a,A b){int x=0;for(int j=0;j<4;j++)x+=a[j]*b[j];return x;}
int det(A a,A b,A c,A d){return -dot(normal(a,b,c),d);}
struct R{A coef;int h;array<int8_t,40> val{};};
struct Model{vector<R> rs;int D=0;};
array<int,40> cnt{};vector<int> seq;
int N=7,LIMIT=11;I nodes[41]{},noncanon=0,prune_simple=0,prune_plane=0,prune_extreme=0,prune_invalid=0,leaves=0,unsigned_fail=0;ofstream out;
I P(int h,int d){I den=1LL<<(h-1);return (I(max(69*h+31*d*d,70*h+30*d*d))*10000+den-1)/den;}
bool canonical(){for(auto &p:perms){for(int i=0;i<40;i++){int diff=cnt[i]-cnt[p[i]];if(diff<0)return false;if(diff>0)break;}}return true;}
Model init(){Model M;vector<int> ts;for(int i=0;i<40;i++)if(cnt[i])ts.push_back(i);if(ts.size()<4)return M;
 A a{},b{},c{},d{};int D=0;
 for(int i=0;i<(int)ts.size()&&!D;i++)for(int j=i+1;j<(int)ts.size()&&!D;j++)for(int k=j+1;k<(int)ts.size()&&!D;k++)for(int l=k+1;l<(int)ts.size()&&!D;l++)if((D=det(types[ts[i]],types[ts[j]],types[ts[k]],types[ts[l]])))a=types[ts[i]],b=types[ts[j]],c=types[ts[k]],d=types[ts[l]];
 if(!D)return M;M.D=D;array<A,4> cs;for(int k=0;k<4;k++)cs[k]={a[k],b[k],c[k],d[k]};assert(det(cs[0],cs[1],cs[2],cs[3])==D);
 for(A z:types){A x={det(z,cs[1],cs[2],cs[3]),det(cs[0],z,cs[2],cs[3]),det(cs[0],cs[1],z,cs[3]),det(cs[0],cs[1],cs[2],z)};R r;r.coef=x;r.h=0;bool ok=true;for(int i=0;i<40;i++){int t=dot(x,types[i]);int v=t==0?0:t==D?1:t==-D?-1:2;r.val[i]=v;if(cnt[i]){if(v==2){ok=false;break;}if(v)r.h+=cnt[i];}}if(ok){assert(r.h);M.rs.push_back(r);}}
 assert(M.rs.size()>=4&&M.rs.size()<=40);return M;
}
Model add(const Model&M,int x){if(!M.D)return init();Model out;out.D=M.D;for(auto&r:M.rs)if(r.val[x]!=2){out.rs.push_back(r);if(r.val[x])out.rs.back().h++;}assert(out.rs.size()>=4);return out;}
vector<U> plane_masks(const Model&M,const vector<int>&order,bool full){int Rn=M.rs.size();vector<U> out;auto insert=[&](A v){if(v==A{})return;U mask=0;for(int l=0;l<Rn;l++)if(!dot(v,M.rs[l].coef))mask|=U(1)<<l;if(find(out.begin(),out.end(),mask)==out.end())out.push_back(mask);};
 bool done=false;for(int i:order){if(done)break;for(int j:order){if(i==j)continue;for(int k:order){if(k==i||k==j)continue;A v=normal(M.rs[i].coef,M.rs[j].coef,M.rs[k].coef);if(v!=A{}){insert(v);done=true;break;}}if(done)break;}}
 for(int t=0;t<40;t++)if(cnt[t])insert(types[t]);
 if(full)for(int i=0;i<Rn;i++)for(int j=i+1;j<Rn;j++)for(int k=j+1;k<Rn;k++)insert(normal(M.rs[i].coef,M.rs[j].coef,M.rs[k].coef));return out;
}
I sum_mask(const vector<I>&v,U mask){I s=0;for(;mask;mask&=mask-1)s+=v[__builtin_ctzll(mask)];return s;}
bool leaf_cost(const Model&M,const vector<I>&v,const vector<I>&p){int Rn=M.rs.size();I tot=accumulate(v.begin(),v.end(),I(0)),target=LIMIT*unit;if(tot<=target)return true;for(int i=0;i<Rn;i++)if(tot-v[i]+p[i]<=target)return true;
 vector<int> order(Rn);iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int i,int j){return v[i]>v[j];});
 for(U m:plane_masks(M,order,true))if(3*unit+tot-sum_mask(v,m)<=target)return true;
 for(int i=0;i<Rn;i++)for(int j=i+1;j<Rn;j++){U mask=0;for(int k=0;k<Rn;k++)if(normal(M.rs[i].coef,M.rs[j].coef,M.rs[k].coef)==A{})mask|=U(1)<<k;if(2*unit+tot-sum_mask(v,mask)<=target)return true;}
 return false;
}
bool bound(const Model&M,int start,int rem){if(!M.D)return false;int Rn=M.rs.size();I target=LIMIT*unit;vector<I> v(Rn);I tot=0;A lens{};for(int t=0;t<40;t++)if(cnt[t])for(int j=0;j<4;j++)if(types[t][j])lens[j]+=cnt[t];for(int i=0;i<Rn;i++){auto&r=M.rs[i];bool anyzero=false,anyinvalid=false;for(int t=start;t<40;t++){if(r.val[t]==0)anyzero=true;if(r.val[t]==2)anyinvalid=true;}int h=r.h+(anyzero?0:rem);int rowmax=0;for(int j=0;j<4;j++)if(r.coef[j]){rowmax=max(rowmax,lens[j]);if(!anyinvalid){int best=-1;for(int t=start;t<40;t++)best=max(best,(r.val[t]!=0)-(types[t][j]!=0));if(r.h-lens[j]+rem*best<0){prune_invalid++;return true;}}}if(!rem&&(h<2||h<rowmax)){prune_invalid++;return true;}h=max(h,rowmax);v[i]=C[N][h];tot+=v[i];}
 if(tot<=target){prune_simple++;return true;}
 for(int i=0;i<Rn;i++)if(tot-v[i]+700000<=target){prune_simple++;return true;}
 vector<int> order(Rn);iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int i,int j){return v[i]>v[j];});vector<U> planes=plane_masks(M,order,false);
 for(U m:planes)if(3*unit+tot-sum_mask(v,m)<=target){prune_plane++;return true;}
 if(!rem){vector<I> p(Rn);for(int i=0;i<Rn;i++)p[i]=P(M.rs[i].h,M.rs[i].h-2);if(leaf_cost(M,v,p)){prune_plane++;return true;}return false;}
 vector<vector<I>> ext;vector<I> sums;for(int t=start;t<40;t++){vector<I> e(Rn);for(int i=0;i<Rn;i++){auto&r=M.rs[i];int z=r.val[t];e[i]=z==2?0:C[N][r.h+(z?rem:0)];}sums.push_back(accumulate(e.begin(),e.end(),I(0)));ext.push_back(move(e));}
 if(*max_element(sums.begin(),sums.end())<=target){prune_extreme++;return true;}
 for(int i:order){bool ok=true;for(int t=0;t<(int)ext.size();t++)if(sums[t]-ext[t][i]+700000>target){ok=false;break;}if(ok){prune_extreme++;return true;}}
 for(U m:planes){bool ok=true;for(int t=0;t<(int)ext.size();t++)if(3*unit+sums[t]-sum_mask(ext[t],m)>target){ok=false;break;}if(ok){prune_extreme++;return true;}}
 int i=order[0],j=order[1];U mask=0;for(int k=0;k<Rn;k++)if(normal(M.rs[i].coef,M.rs[j].coef,M.rs[k].coef)==A{})mask|=U(1)<<k;bool ok=true;for(int t=0;t<(int)ext.size();t++)if(2*unit+sums[t]-sum_mask(ext[t],mask)>target){ok=false;break;}if(ok){prune_extreme++;return true;}
 return false;
}
void rec(int start,const Model&M){int k=seq.size(),rem=N-k;nodes[k]++;if(bound(M,start,rem))return;if(!rem){leaves++;if(!M.D)return;unsigned_fail++;out<<N;for(int x:cnt)out<<' '<<x;out<<endl;return;}for(int t=start;t<40;t++){cnt[t]++;seq.push_back(t);if(canonical())rec(t,add(M,t));else noncanon++;seq.pop_back();cnt[t]--;}}
void setup(){for(int i=-1;i<=1;i++)for(int j=-1;j<=1;j++)for(int k=-1;k<=1;k++)for(int l=-1;l<=1;l++){A a={i,j,k,l};if(a!=A{}&&canon(a)==a)types.push_back(a);}sort(types.begin(),types.end(),[](A a,A b){if(weight(a)!=weight(b))return weight(a)>weight(b);return a<b;});assert(types.size()==40);A p={0,1,2,3};do{for(int signs=0;signs<16;signs++){array<int,40>P{};for(int i=0;i<40;i++){A a;for(int j=0;j<4;j++)a[j]=types[i][p[j]]*((signs>>j&1)?-1:1);P[i]=idx(a);}if(find(perms.begin(),perms.end(),P)==perms.end())perms.push_back(P);}}while(next_permutation(p.begin(),p.end()));assert(perms.size()==192);}
void read_costs(){ifstream f("/tmp/curvature_cost.txt");int n,h,d;I c;while(f>>n>>h>>d>>c)C[n][h]=max(C[n][h],c),CS[n][h][d]=c;for(int h=2;h<=N;h++){assert(C[N][h]);for(int d=h%2;d<=h-2;d+=2)assert(CS[N][h][d]>0);}C[N][1]=2*C[N][2]-C[N][3];for(int h=2;h<N;h++){assert(C[N][h]>=C[N][h+1]);assert(C[N][h-1]-2*C[N][h]+C[N][h+1]>=0);}}
int main(int argc,char**argv){N=argc>1?atoi(argv[1]):7;assert(N>=7&&N<=25);if(argc>4)LIMIT=atoi(argv[4]);if(argc>2)out.open(argv[2]);read_costs();setup();if(argc>3){int first=atoi(argv[3]);assert(first>=0&&first<40);cnt[first]=1;seq.push_back(first);if(canonical())rec(first,Model{});}else rec(0,Model{});cout<<"N "<<N<<" nodes";for(int k=0;k<=N;k++)cout<<' '<<nodes[k];cout<<" noncanon "<<noncanon<<" simple "<<prune_simple<<" plane "<<prune_plane<<" extreme "<<prune_extreme<<" invalid "<<prune_invalid<<" leaves "<<leaves<<" residual "<<unsigned_fail<<endl;return 0;}
