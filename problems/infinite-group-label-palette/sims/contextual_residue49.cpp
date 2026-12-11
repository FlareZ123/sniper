// Contextual bounded-marker allocation, for residual small bundles and sparse return hubs.
// Independent discovery; the final ordered replay checks each retained pair.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <numeric>
#include <vector>
using namespace std;
using Mask=uint32_t;
constexpr int Q=6,M=3,B=4,K=B*B,H=4,R=5;
struct P{int b,x,y,r;int get(int c)const{return c==(b+1)%3?x:y;}};
vector<P>pts;int N;
int idx(int b,int x,int y,int r){return ((b*B+x)*B+y)*Q+r;}
vector<int> fullIndex(3*B*B*Q,-1);
int code(int x,int y){return x*B+y;}
int mod(int x){return (x%Q+Q)%Q;}
int gcd3(int a,int b,int c){return gcd(gcd(abs(a),abs(b)),abs(c));}
bool safe(const P&p,initializer_list<int>cs){int x=0,y=0;for(int c:cs){x+=c==(p.b+1)%3;y+=c==(p.b+2)%3;}return (p.x!=x||p.y!=y)&&gcd3(p.x-x,p.y-y,mod(p.r-(int)cs.size()))==1;}
bool direct(const P&p,const P&q){if(p.b==q.b)return(p.x!=q.x||p.y!=q.y)&&gcd3(p.x-q.x,p.y-q.y,mod(p.r-q.r))==1;for(int c=0;c<3;c++)if(c!=p.b&&c!=q.b){int a=p.get(c)-q.get(c);return a&&gcd(abs(a),mod(p.r-q.r))==1;}return false;}
int inward(const P&p,int a){int r=0;for(int z=0;z<3;z++)if(safe(p,{a,z}))r|=1<<z;return r;}
bool eligible(const P&p,const P&q,int a,int b){if(a==b)return false;int x=inward(p,a),y=inward(q,b);if(!(x&y)||__builtin_popcount(x)<2||__builtin_popcount(y)<2)return false;for(int z=0;z<3;z++)if(safe(p,{a,b,z})&&safe(q,{a,b,z}))return true;return false;}
Mask add(const P&p,Mask a,Mask b){Mask z=0;for(;a;a&=a-1){int h=__builtin_ctz(a),x=h/B,y=h%B;for(Mask t=b;t;t&=t-1){int j=__builtin_ctz(t),u=j/B,v=j%B;if(x+u<=p.x&&y+v<=p.y)z|=1U<<code(x+u,y+v);}}return z;}
Mask complement(const P&p,Mask a){Mask z=0;for(;a;a&=a-1){int h=__builtin_ctz(a),x=h/B,y=h%B;if(x<=p.x&&y<=p.y)z|=1U<<code(p.x-x,p.y-y);}return z;}
int port(const P&p,int c){return code(c==(p.b+1)%3,c==(p.b+2)%3);}
Mask loads(const P&p,const vector<int>&cs,int n){Mask a=1,b=0;for(int c:cs)b|=1U<<port(p,c);while(n--)a=add(p,a,b);return a;}
Mask dec(const P&p,int n){if(n==4){Mask z=0;for(int a=0;a<3;a++)for(int b=a+1;b<3;b++)if(inward(p,a)&inward(p,b))z|=add(p,1U<<port(p,a),1U<<port(p,b));return z;}if(n==3&&!safe(p,{p.b}))return 0;vector<int> cs;for(int c=0;c<3;c++)if(safe(p,{c}))cs.push_back(c);return loads(p,cs,n);}
// S0, S1, A, B; A=(1,1,0) and B=(2,0,0), ordered m,n,d.
const array<array<int,3>,H>bundlelabels={{{1,0,0},{1,0,1},{1,1,0},{2,0,0}}};
vector<Mask> opt,need,decor;
Mask&O(int i,int k,int l){return opt[((size_t)i*N+k)*H+l];}
Mask&V(int i,int k,int l,int s){return need[(((size_t)i*N+k)*H+l)*R+s];}
Mask&A(int i,int s){return decor[i*R+s];}
void prepare(){for(int b=0;b<3;b++)for(int x=0;x<=M;x++)for(int y=0;y<=M;y++)for(int r=0;r<Q;r++){P p{b,x,y,r};if(__builtin_popcount(inward(p,b))>=2){fullIndex[idx(b,x,y,r)]=pts.size();pts.push_back(p);}}N=pts.size();printf("profiles %d\n",N);
 opt.resize((size_t)N*N*H);need.resize((size_t)N*N*H*R);decor.resize(N*R);
 for(int i=0;i<N;i++)for(int s=0;s<R;s++)A(i,s)=dec(pts[i],s);
 for(int i=0;i<N;i++)for(int k=0;k<N;k++){auto&p=pts[i];auto&q=pts[k];vector<int>ol,el;for(int z=0;z<3;z++){if(safe(p,{p.b,z})&&safe(q,{p.b,z}))ol.push_back(z);if(eligible(p,q,p.b,z))el.push_back(z);}
 for(int h=0;h<H;h++){auto[m,n,d]=bundlelabels[h];if(d&&!direct(p,q))continue;auto a=loads(q,el,m),b=loads(q,ol,n);if(d)a=add(q,a,loads(q,{p.b},1));O(i,k,h)=add(q,a,b);for(int s=0;s<R;s++)V(i,k,h,s)=complement(q,add(q,O(i,k,h),A(k,s)));}}
}
// Pair labels c=rich flag, f=2*leftReturn+rightReturn. Rich incidences to
// return hubs already covered by signed theorem; exclude such pair labels.
int lf(int x,int y){return 2*x+y;}
vector<int> orb[2][3];vector<array<int,4>> reps;vector<char>C;
bool valid(int c,int f){return !c||f==0;}
bool rel(int c,int f,int i,int j){return C[orb[c][f][i*N+j]];}
void prepare_orbits(){vector<array<int,3>>perms;array<int,3>p={0,1,2};do{perms.push_back(p);}while(next_permutation(p.begin(),p.end()));vector<vector<int>> maps(6,vector<int>(N));for(int a=0;a<6;a++)for(int i=0;i<N;i++){auto z=pts[i];auto pi=perms[a];int b=pi[z.b],x=z.x,y=z.y;if(pi[(z.b+1)%3]!=(b+1)%3)swap(x,y);maps[a][i]=fullIndex[idx(b,x,y,z.r)];assert(maps[a][i]>=0);}for(int c=0;c<2;c++)for(int f=0;f<3;f++)if(valid(c,f))orb[c][f].assign(N*N,-1);
 for(int c=0;c<2;c++)for(int f=0;f<3;f++)if(valid(c,f))for(int i=0;i<N;i++)for(int j=0;j<N;j++)if(orb[c][f][i*N+j]<0){int h=reps.size();reps.push_back({c,f,i,j});int g=2*(f%2)+f/2;for(int a=0;a<6;a++){int u=maps[a][i],v=maps[a][j];orb[c][f][u*N+v]=orb[c][g][v*N+u]=h;}}
 C.assign(reps.size(),1);printf("orbits %zu\n",reps.size());}
bool extension(int c,int f,int i,int j,long long&tests){int x=f/2,y=f%2;for(int w=0;w<2;w++){if(w&&(x||y))continue;for(int a=0;a<2;a++)for(int b=0;b<2;b++){if(c&&a&&b)continue;int u=lf(x,w),v=lf(y,w);if(!valid(a,u)||!valid(b,v))continue;
 vector<int>ks[Q];for(int k=0;k<N;k++)if(rel(a,u,i,k)&&rel(b,v,j,k))ks[pts[k].r].push_back(k);
 for(int h=2*a;h<2*a+2;h++)for(int g=2*b;g<2*b+2;g++)for(int s=w?4:0;s<=(w?4:3);s++)for(int r=0;r<Q;r++){bool yes=false;tests++;for(int k:ks[r])if(O(i,k,h)&V(j,k,g,s)){yes=true;break;}if(!yes)return false;}
 }}return true;}
void prune(){prepare_orbits();for(int it=0;;it++){auto D=C;int old=0,n=0;long long t=0;for(int h=0;h<(int)C.size();h++)if(C[h]){old++;auto[c,f,i,j]=reps[h];if(extension(c,f,i,j,t))n++;else D[h]=0;}printf("prune %d %d -> %d (%lld tests)\n",it,old,n,t);if(n==old)break;C=move(D);}long long t=0,n=0;for(int c=0;c<2;c++)for(int f=0;f<3;f++)if(valid(c,f))for(int i=0;i<N;i++)for(int j=0;j<N;j++)if(rel(c,f,i,j)){n++;assert(extension(c,f,i,j,t));}printf("PASS %lld ordered pairs, %lld extensions\n",n,t);assert(n>0&&t>0);}
// Root is a rich A edge (both endpoints nonreturn). Allocate one eligible,
// one ordinary, no direct, plus independent private branches.
void roots(){vector<int> byres[Q];for(int i=0;i<N;i++)byres[pts[i].r].push_back(i);int bad=0,total=0;for(int r=0;r<Q;r++)for(int s=0;s<Q;s++)for(int l=0;l<4;l++)for(int m=0;m<4;m++){
 bool found=false;for(int i:byres[r]){if(found)break;auto&p=pts[i];if(!A(i,l))continue;for(int j:byres[s]){if(found)break;auto&q=pts[j];if(!rel(1,0,i,j)||!A(j,m))continue;
 for(int a=0;a<3&&!found;a++)for(int b=0;b<3&&!found;b++)if(eligible(p,q,a,b))for(int x=0;x<3&&!found;x++)for(int y=0;y<3&&!found;y++)if(safe(p,{x,y})&&safe(q,{x,y})){
 int px=p.x-port(p,a)/B-port(p,x)/B,py=p.y-port(p,a)%B-port(p,x)%B;
 int qx=q.x-port(q,b)/B-port(q,y)/B,qy=q.y-port(q,b)%B-port(q,y)%B;
 if(px>=0&&py>=0&&qx>=0&&qy>=0&&(A(i,l)&(1U<<code(px,py)))&&(A(j,m)&(1U<<code(qx,qy))))found=true;
 }}}
 total++;if(!found){bad++;printf("root FAIL %d %d %d %d\n",r,s,l,m);}}
 printf("ROOT %d/%d failed\n",bad,total);assert(bad==0&&total==576);}
int main(){setvbuf(stdout,nullptr,_IOLBF,0);prepare();prune();roots();}
