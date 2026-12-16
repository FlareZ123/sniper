#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using U=uint32_t;
U bit(int i){return U(1)<<i;} int pc(U x){return __builtin_popcount(x);} int ct(U x){return __builtin_ctz(x);}
U arc(int l,int a,int b){U s=0;for(int i=a;;i=(i+1)%l){s|=bit(i);if(i==b)return s;}}
vector<int> members(U x){vector<int>v;while(x){int i=ct(x);x^=bit(i);v.push_back(i);}return v;}
struct Rep {int a,b,t; U mask;};
struct Mode {int a,b,t;U S,A,B,Ai,Bi;Mode(int l,int a_,int b_,int t_):a(a_),b(b_),t(t_),S(bit(a)|bit((a+1)%l)|bit(b)|bit((b+1)%l)),A(arc(l,(a+1)%l,b)),B(arc(l,(b+1)%l,a)),Ai(A&~S),Bi(B&~S){assert(pc(S)==4&&!(S&bit(t)));}};
struct DSU {array<int,32> p;DSU(){for(int i=0;i<32;i++)p[i]=i;}int find(int i){while(i!=p[i])i=p[i];return i;}bool join(int i,int j){i=find(i);j=find(j);if(i==j)return false;p[i]=j;return true;}};
bool in(U s,U a){return !(s&~a);} bool rradj(int l,Rep p,Rep q){return !in(q.mask,arc(l,p.b,p.t))&&!in(q.mask,arc(l,p.t,p.a));}
bool mradj(Mode p,Rep q){if(in(q.mask,p.A)||in(q.mask,p.B))return false;U base=bit(q.a)|bit(q.b);return q.t!=p.t||!((in(base,p.A)&&(p.Bi&bit(q.t)))||(in(base,p.B)&&(p.Ai&bit(q.t))));}
bool mmadj(int l,Mode p,Mode q){U C=bit(q.a)|bit((q.a+1)%l),D=bit(q.b)|bit((q.b+1)%l);return !in(C|D,p.A)&&!in(C|D,p.B)&&!(p.t==q.t&&((in(C,p.A)&&in(D,p.B))||(in(C,p.B)&&in(D,p.A))));}
struct Core {
 int l;U blocked;vector<Rep> R;vector<vector<unsigned char>> A;vector<vector<U>> deletes;
 Core(int l_,U bl,bool strict=false):l(l_),blocked(bl),deletes(l+1){
  // In the original cycle precisely the unblocked edges are actual adjacencies
  // among the retained marked vertices. Auxiliary representatives have exactly
  // one such pair; its edge is their base.
  for(int a=0;a<l;a++)if(!(bl&bit(a)))for(int t=0;t<l;t++){
   int b=(a+1)%l;if(t==a||t==b)continue;
   if(t==(a+l-1)%l&&(strict||!(bl&bit(t))))continue;
   if(t==(b+1)%l&&(strict||!(bl&bit(b))))continue;
   R.push_back({a,b,t,bit(a)|bit(b)|bit(t)});
  }
  A.assign(R.size(),vector<unsigned char>(R.size()));
  for(int i=0;i<(int)R.size();i++)for(int j=0;j<i;j++){A[i][j]=A[j][i]=rradj(l,R[i],R[j]);assert(A[i][j]==rradj(l,R[j],R[i]));}
  for(U D=0;D<bit(l);D++){
   bool ok=true;for(int i:members(bl))if((D&bit(i))&&(D&bit((i+1)%l))){ok=false;break;}
   if(ok)deletes[pc(D)].push_back(D);
  }
 }
 bool check(Mode x,Mode y,bool e,U C,const vector<int>&r){
  vector<int>W=members(C);W.push_back(l);W.push_back(l+1);for(int i:r)W.push_back(l+2+i);assert((int)W.size()==l);
  auto adj=[&](int a,int b){if(a>b)swap(a,b);if(a==b)return false;if(b<l)return b-a==1||b-a==l-1;if(b==l)return !!(x.S&bit(a));if(b==l+1)return a==l?e:!!(y.S&bit(a));auto q=R[b-l-2];if(a<l)return !!(q.mask&bit(a));if(a==l)return mradj(x,q);if(a==l+1)return mradj(y,q);return bool(A[a-l-2][b-l-2]);};
  DSU d;int E=0;for(int i=0;i<l;i++)for(int j=0;j<i;j++)if(adj(W[i],W[j])){E++;if(!d.join(i,j))return false;}return E==l-1;
 }
 // Return number of auxiliary representatives in a lifted forbidden tree,
 // or -1 if this small certificate search has no witness.
 int find(Mode x,Mode y,bool e,int rmax){
  vector<int> ax(R.size()),ay(R.size());for(int i=0;i<(int)R.size();i++){ax[i]=mradj(x,R[i]);ay[i]=mradj(y,R[i]);}
  for(int r=0;r<=min(rmax,l-2);r++)for(U D:deletes[r+2]){
   U C=(bit(l)-1)^D;DSU d;int E=0;bool forest=true;
   auto join=[&](int i,int j){if(!d.join(i,j))forest=false;E++;};
   for(int i:members(C))if(C&bit((i+1)%l))join(i,(i+1)%l);
   for(int i:members(C&x.S))join(i,l);for(int i:members(C&y.S))join(i,l+1);if(e)join(l,l+1);
   if(!forest)continue;
   int base=pc(C)+2,comp=base-E;
   if(r==0){if(comp==1){assert(check(x,y,e,C,{}));return r;}continue;}
   vector<int> ids(l+2,-1);int cnt=0;for(int i:members(C|bit(l)|bit(l+1))){int j=d.find(i);if(ids[j]<0)ids[j]=cnt++;}assert(cnt==comp);
   vector<pair<int,U>>Q;Q.reserve(R.size());
   for(int i=0;i<(int)R.size();i++){
    U nbr=R[i].mask&C;if(ax[i])nbr|=bit(l);if(ay[i])nbr|=bit(l+1);U touch=0;bool ok=true;
    for(int j:members(nbr)){U h=bit(ids[d.find(j)]);if(touch&h){ok=false;break;}touch|=h;}
    if(ok)Q.emplace_back(i,touch);
   }
   int need=cnt+r-1;vector<int> chosen;chosen.reserve(r);
   auto rec=[&](auto&&self,int at,int left,DSU f,int ne)->bool{
    if(ne>need)return false;if(!left){if(ne==need){assert(check(x,y,e,C,chosen));return true;}return false;}
    int v=cnt+(r-left);
    for(int i=at;i<=(int)Q.size()-left;i++){
     auto[j,t]=Q[i];int nE=ne+pc(t);DSU g=f;bool ok=true;
     for(int k:members(t))if(!g.join(v,k)){ok=false;break;}if(!ok)continue;
     for(int k=0;k<(int)chosen.size();k++)if(A[j][chosen[k]]){nE++;if(!g.join(v,cnt+k)){ok=false;break;}}if(!ok||nE>need)continue;
     chosen.push_back(j);if(self(self,i+1,left-1,g,nE))return true;chosen.pop_back();
    }
    return false;
   };
   if(rec(rec,0,r,DSU(),0))return r;
  }
  return -1;
 }
};
struct Test {int p,c,d,t,u;bool operator<(const Test&o)const{return tie(p,c,d,t,u)<tie(o.p,o.c,o.d,o.t,o.u);}};
int expanded(int l,U bl,Mode x,Mode y,bool e,int rmax,int which){
 int pos[32],m=0;U B=0;for(int i=0;i<l;i++){pos[i]=m++;if(bl&bit(i)){B|=bit(m-1+!!(which&bit(i)));m++;}}
 Core G(m,B,true);return G.find(Mode(m,pos[x.a],pos[x.b],pos[x.t]),Mode(m,pos[y.a],pos[y.b],pos[y.t]),e,rmax);
}
int main(int argc,char**argv){int maxr=argc>1?atoi(argv[1]):3;int start=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):100000000;
 long long total=0,bad=0,expanded_ok=0;array<long long,32>hist{},ehist{};int group=0;auto t0=chrono::steady_clock::now();
 for(int l=5;l<=10;l++)for(U bl=0;bl<bit(l);bl++){
  if(l==5&&!bl)continue;vector<Test>T;
  for(int p=2;p<=l/2;p++)if(!(bl&(1|bit(p)))){
   U S=3|(3<<p);
   for(int c=0;c<l;c++)for(int d=c+2;d<l;d++)if(!(c==0&&d==l-1)&&!(bl&(bit(c)|bit(d)))){
    U Q=bit(c)|bit((c+1)%l)|bit(d)|bit((d+1)%l);if(Q==S)continue;
    for(int t:members((bit(l)-1)^S))for(int u:members((bit(l)-1)^Q)){
     if((S|Q|bit(t)|bit(u))!=bit(l)-1)continue;T.push_back({p,c,d,t,u});
    }
   }
  }
  if(T.empty())continue;int id=group++;if(id<start||id>=end)continue;
  Core G(l,bl);int fails=0;
  for(auto a:T){Mode x(l,0,a.p,a.t),y(l,a.c,a.d,a.u);bool e=mmadj(l,x,y);assert(e==mmadj(l,y,x));int r=G.find(x,y,!e,min(5,maxr));total++;if(r<0){for(U w:{U(0),bl}){int rr=expanded(l,bl,x,y,!e,maxr,w);if(rr>=0){r=rr;expanded_ok++;ehist[rr]++;break;}}}if(r<0){bad++;fails++;if(bad<=20)cerr<<"MISS l="<<l<<" bl="<<bl<<" p="<<a.p<<" c="<<a.c<<" d="<<a.d<<" t="<<a.t<<" u="<<a.u<<" expect="<<e<<"\n";}else hist[r]++;}
  if(id%100==0||fails&&bad<20)cerr<<"group="<<id<<" l="<<l<<" bl="<<bl<<" tests="<<total<<" bad="<<bad<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<"\n";
 }
 cout<<"groups="<<group<<" total="<<total<<" bad="<<bad<<" hist=";for(int i=0;i<=maxr;i++)cout<<i<<":"<<hist[i]<<" ";cout<<" expanded="<<expanded_ok<<" ehist=";for(int i=0;i<=maxr;i++)cout<<i<<":"<<ehist[i]<<" ";cout<<"\n";return bad?1:0;
}
