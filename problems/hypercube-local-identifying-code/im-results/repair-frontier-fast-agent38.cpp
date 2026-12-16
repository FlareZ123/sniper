#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
#include <unordered_map>
using namespace std; using U=__uint128_t;
ostream& operator<<(ostream& o,U x){if(x>=10)o<<x/10;return o<<char('0'+int(x%10));}
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));} int ct(U x){assert(x);return (uint64_t)x?__builtin_ctzll((uint64_t)x):64+__builtin_ctzll((uint64_t)(x>>64));} U bit(int i){return U(1)<<i;}
struct Ball{U mask;int center;};
struct H128{size_t operator()(U x)const{return std::hash<uint64_t>{}((uint64_t)x)^((std::hash<uint64_t>{}((uint64_t)(x>>64))*0x9e3779b97f4a7c15ULL));}};
struct Search{
 vector<int> W; vector<U> balls; vector<Ball> coverballs;vector<vector<Ball>> cb; array<U,128> far,tooFar; vector<U> badTrip; vector<vector<U>> incidentMasks;
 unordered_map<U,vector<int>,H128> good; unordered_map<U,int,H128> bad; vector<U> neighborhoods; U anchors,all; int target,cap,mode; unsigned long long nodes=0, leaves=0;
 Search(vector<int> w,int r,int k,int m):W(w),target(r),cap(k),mode(m){
  assert(W.size()<=128); anchors=mode==2?bit(10)-1:15; all=W.size()==128?~U(0):bit(W.size())-1;
  map<U,int> unique;
  for(int y=0;y<1024;y++)if(pc(y)%2!=(mode==2)){U B=0;for(int i=0;i<(int)W.size();i++)if(pc(y^W[i])==1)B|=bit(i);if(pc(B)>=2)balls.push_back(B);if(B)unique.emplace(B,y);}
  for(auto [B,y]:unique){bool dom=false;for(auto [C,z]:unique)if(B!=C&&(B&C)==B){dom=true;break;}if(!dom)coverballs.push_back({B,y});}
  for(int x:W){U L=0;for(int i=0;i<(int)W.size();i++)if(pc(x^W[i])<=2)L|=bit(i);neighborhoods.push_back(L);}
  cb.resize(W.size());for(int i=0;i<(int)W.size();i++)for(Ball B:coverballs)if(B.mask&bit(i))cb[i].push_back(B);
  int n=W.size();incidentMasks.resize(n);for(U B:balls)for(U T=B;T;T&=T-1)incidentMasks[ct(T)].push_back(B);
  badTrip.resize(n*n*n);far.fill(0);tooFar.fill(0);
  for(int i=0;i<n;i++)for(int j=0;j<n;j++){int d=pc(W[i]^W[j]);if(d>=4)far[i]|=bit(j);if(mode==0&&d>6)tooFar[i]|=bit(j);}
  if(mode!=2)for(int i=0;i<n;i++)for(U J=far[i]&~(bit(i+1)-1);J;J&=J-1){int j=ct(J);for(U K=far[i]&far[j]&~(bit(j+1)-1);K;K&=K-1){int k=ct(K);U B=0;for(U L=far[i]&far[j]&far[k];L;L&=L-1){int l=ct(L);int ids[4]={i,j,k,l};bool bad=false;for(int a=0;a<4;a++){int deg=0;for(int b=0;b<4;b++){int d=pc(W[ids[a]]^W[ids[b]]);if(d==4)deg++;if(d>(mode==0?6:4))bad=true;}if(mode==0&&deg<2)bad=true;}if(bad)B|=bit(l);}badTrip[(i*n+j)*n+k]=B;}}

 }
 U safeRec(U P,U R,int rem,const array<U,128>& hard,const vector<U>& hyper){
  if(rem==0)return R;if(pc(P)<rem)return 0;while(P){int i=ct(P);P&=P-1;U r=R|bit(i);bool valid=true;if(pc(r)>=3)for(U e:hyper)if((e&r)==e){valid=false;break;}if(valid){U v=safeRec(P&~hard[i],r,rem-1,hard,hyper);if(v)return v;}if(pc(P)<rem)return 0;}return 0;
 }
 U hasSafe(U S){
  if(pc(S)<target)return 0;array<U,128> hard{};vector<U> hyper;for(U B:balls){U J=S&B;int k=pc(J);if(k==2){int i=ct(J),j=ct(J&(J-1));hard[i]|=bit(j);hard[j]|=bit(i);}else if(k>=3&&k<=target)hyper.push_back(J);}
  return safeRec(S,0,target,hard,hyper);
 }
 bool cover(U S,int k,vector<int>& out){
  if(!S)return true;auto g=good.find(S);if(g!=good.end()&&(int)g->second.size()<=k){out.insert(out.end(),g->second.begin(),g->second.end());return true;}auto b=bad.find(S);if(b!=bad.end()&&b->second>=k)return false;int orig=out.size();bool ok=coverInner(S,k,out);if(good.size()+bad.size()>1000000){good.clear();bad.clear();}if(ok)good[S]=vector<int>(out.begin()+orig,out.end());else bad[S]=max(bad[S],k);return ok;
 }
 bool localCover(U S,int a,vector<int>&out){for(Ball B:cb[a]){U T=S&~B.mask;if(!T){out={B.center};return true;}for(Ball C:cb[ct(T)])if(!(T&~C.mask)){out={B.center,C.center};return true;}}return false;}
 bool coverInner(U S,int k,vector<int>& out){
  if(!S)return true;if(!k)return false;if(pc(S)<=k){while(S){int i=ct(S);Ball B=cb[i][0];out.push_back(B.center);S&=~B.mask;}return true;}
  int mx=0;for(Ball B:coverballs)mx=max(mx,pc(B.mask&S));if(mx*k<pc(S))return false;
  int best=1000000;U Q=S;vector<Ball> opts;while(Q){int i=ct(Q);Q&=Q-1;vector<Ball> cur;for(Ball B:cb[i]){U T=B.mask&S;if(pc(T)+mx*(k-1)>=pc(S))cur.push_back({T,B.center});}if((int)cur.size()<best){best=cur.size();opts=move(cur);if(best==0)return false;if(best==1)break;}}
  sort(opts.begin(),opts.end(),[](Ball a,Ball b){int x=pc(a.mask),y=pc(b.mask);return x==y?a.mask<b.mask:x>y;});opts.erase(std::unique(opts.begin(),opts.end(),[](Ball a,Ball b){return a.mask==b.mask;}),opts.end());for(Ball B:opts){out.push_back(B.center);if(cover(S&~B.mask,k-1,out))return true;out.pop_back();}return false;
 }
 bool greedy(U S,int k,vector<int>& out){while(S&&k--){Ball best{0,0};int z=0;for(Ball B:coverballs){int v=pc(B.mask&S);if(v>z){z=v;best=B;}}assert(z);out.push_back(best.center);S&=~best.mask;}if(!S)return true;out.clear();return false;}
 void dfs(U S,U P){
  ++nodes;U R=hasSafe(S);if(R){cout<<"S "<<R<<"\n";++leaves;return;}
  if(mode==2||(mode==0&&target==5&&cap==6)){int limit=mode==2?7:6;for(U B:balls){if(pc(B&S)>=limit){cout<<"J "<<B<<"\n";++leaves;return;}if(pc(B&S)==limit-1){U T=B&P;while(T){int i=ct(T);T&=T-1;P&=~bit(i);cout<<"JX "<<i<<" "<<B<<"\n";}}}}
  int n=W.size();auto exclude=[&](U T,U f){T&=P;while(T){int v=ct(T);T&=T-1;P&=~bit(v);cout<<"F "<<v<<" "<<f<<"\n";}};
  if(mode!=2){for(U I=S;I;I&=I-1){int i=ct(I);exclude(tooFar[i],bit(i));for(U J=(I&(I-1))&far[i];J;J&=J-1){int j=ct(J);for(U K=(J&(J-1))&far[i]&far[j];K;K&=K-1){int k=ct(K);U f=bit(i)|bit(j)|bit(k);exclude(badTrip[(i*n+j)*n+k],f);for(U L=(K&(K-1))&far[i]&far[j]&far[k];L;L&=L-1){int l=ct(L);exclude(far[i]&far[j]&far[k]&far[l],f|bit(l));}}}}
    if(target==5){for(U X=S&~anchors;X;X&=X-1){int x=ct(X);U R=anchors|bit(x),T=P;for(U B:incidentMasks[x])if(pc(B&R)>=2&&!(B&(S&~R)))T&=B;while(T){int v=ct(T);T&=T-1;P&=~bit(v);cout<<"A "<<v<<" "<<R<<"\n";}}}}
  U Q=P;
  vector<int> out;for(U AS=mode==1?0:S;AS;AS&=AS-1){int a=ct(AS);U L=neighborhoods[a];if(mode==2?cover((S|P)&L,1,out):localCover((S|P)&L,a,out)){cout<<"L "<<a<<" "<<out.size();for(int y:out)cout<<" "<<y;cout<<"\n";++leaves;return;}out.clear();}if(greedy(S|P,cap,out)||cover(S|P,cap,out)){cout<<"C "<<out.size();for(int y:out)cout<<" "<<y;cout<<"\n";++leaves;return;}
  if(!P){cerr<<"FAIL "<<S<<" words:";for(int i=0;i<(int)W.size();i++)if(S&bit(i))cerr<<" "<<W[i];cerr<<"\n";exit(1);}int idx=ct(P);
  long long best=-1;Q=P;while(Q){int i=ct(Q);Q&=Q-1;long long score=0;if(mode==2){for(U B:incidentMasks[i]){int z=pc(B&S);score+=z*z+pc(B&P);}}else{U I=S&far[i];for(U J=I;J;J&=J-1){int j=ct(J);for(U K=(J&(J-1))&far[j];K;K&=K-1){int k=ct(K);int a[3]={i,j,k};sort(a,a+3);score+=100*pc(badTrip[(a[0]*n+a[1])*n+a[2]]&P);score+=pc(far[i]&far[j]&far[k]&P);}}for(U B:incidentMasks[i]){int z=pc(B&S);score+=z*z;}}if(score>best){best=score;idx=i;}}

  U b=bit(idx);P&=~b;cout<<"B "<<idx<<"\n";dfs(S|b,P);dfs(S,P);
 }
 void run(){dfs(anchors,all&~anchors);cout<<"END "<<nodes<<" "<<leaves<<"\n";}
};
int main(int argc,char**argv){
 assert(argc>=4);string mode=argv[1];int target=atoi(argv[2]),cap=atoi(argv[3]),chosen=argc>4?atoi(argv[4]):-1;
 if(mode=="BIG6"){
 vector<vector<int>> OO={{6,7,8,9},{6,7,6,8},{6,7,6,7}};int x[4]={0,1,3,4},y[4]={1,2,4,5};
 for(int m=0;m<3;m++){if(chosen>=0&&m!=chosen)continue;auto o=OO[m];vector<int> W,R;for(int j=0;j<6;j++)W.push_back(1<<j);for(int j=0;j<4;j++){int r=(1<<x[j])|(1<<y[j])|(1<<o[j]);W.push_back(r);R.push_back(r);}
 for(int v=0;v<1024;v++){if(pc(v)%2==0||pc(v)==1||find(W.begin(),W.end(),v)!=W.end())continue;bool near=false,ok=true;for(int j=0;j<4;j++){if(pc(v^R[j])<=2)near=true;for(int z:{x[j],y[j]})if(pc(v^((1<<z)|(1<<o[j])))==1)ok=false;}if(near&&ok)W.push_back(v);}cout<<"BIG6 "<<m<<"\n";Search(W,target,cap,2).run();}return 0;}
 bool eq=mode=="EQUI";assert(eq||mode=="MINDEG");vector<vector<int>> AA=eq?vector<vector<int>>{{0,15,51,60},{0,15,51,85},{0,15,51,195}}:vector<vector<int>>{{0,15,113,183},{0,15,51,215},{0,15,113,126},{0,15,51,125}};
 for(int m=0;m<(int)AA.size();m++){if(chosen>=0&&m!=chosen)continue;auto A=AA[m],W=A;for(int v=0;v<1024;v++){if(pc(v)%2||find(A.begin(),A.end(),v)!=A.end())continue;vector<int> rec;int e=0;for(int a:A){int d=pc(v^a);if(d<=2)rec.push_back(a);if(d==4)e++;}if(rec.empty()||(!eq&&any_of(A.begin(),A.end(),[&](int a){return pc(v^a)>6;}))||(rec.size()==1&&e<(eq?3:2)))continue;W.push_back(v);}cout<<mode<<" "<<m<<" "<<target<<" "<<cap<<"\n";Search(W,target,cap,eq?1:0).run();}
}
