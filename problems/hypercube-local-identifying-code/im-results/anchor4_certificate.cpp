// Exact branch certificate for Q10 rho<=4 => tau<=7.
// g++ -O3 -std=c++17 anchor4_certificate.cpp -o anchor4 && ./anchor4 > trace.txt
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std; using U=uint64_t;
int pc(U x){return __builtin_popcountll(x);} int ct(U x){assert(x);return __builtin_ctzll(x);} U bit(int i){return U(1)<<i;}
struct Ball{U mask;int center;};
struct Search{
 vector<int> W; vector<U> balls; vector<Ball> coverballs;vector<vector<Ball>> cb; array<vector<U>,64> forbid;
 U anchors, omit, all; int target, cap; bool equi; unsigned long long nodes=0, leaves=0;
 Search(vector<int> w,int h,int r,int k,bool e):W(w),target(r),cap(k),equi(e){
  assert(W.size()<64); anchors=bit(h)-1; omit=e?0:anchors^1; all=bit(W.size())-1;
  map<U,int> unique;
  for(int y=0;y<1024;y++)if(pc(y)%2){U B=0;for(int i=0;i<(int)W.size();i++)if(pc(y^W[i])==1)B|=bit(i);if(pc(B)>=2)balls.push_back(B);if(B)unique.emplace(B,y);}
  for(auto [B,y]:unique){bool dom=false;for(auto [C,z]:unique)if(B!=C&&(B&C)==B){dom=true;break;}if(!dom)coverballs.push_back({B,y});}
  cb.resize(W.size());for(int i=0;i<(int)W.size();i++)for(Ball B:coverballs)if(B.mask&bit(i))cb[i].push_back(B);
  if(equi)for(int i=0;i<(int)W.size();i++)for(int j=i+1;j<(int)W.size();j++)if(pc(W[i]^W[j])>=4)for(int k=j+1;k<(int)W.size();k++)if(pc(W[i]^W[k])>=4&&pc(W[j]^W[k])>=4)for(int l=k+1;l<(int)W.size();l++)if(pc(W[i]^W[l])>=4&&pc(W[j]^W[l])>=4&&pc(W[k]^W[l])>=4){
   int ids[4]={i,j,k,l};bool longpair=false;for(int a=0;a<4;a++)for(int b=a+1;b<4;b++)if(pc(W[ids[a]]^W[ids[b]])>4)longpair=true;if(!longpair)continue;U F=bit(i)|bit(j)|bit(k)|bit(l);for(int x:ids)forbid[x].push_back(F^bit(x));
  }
 }
 U safeRec(U P,U R,int rem,const array<U,64>& hard,const vector<U>& hyper){
  if(rem==0)return R;if(pc(P)<rem)return 0;while(P){int i=ct(P);P&=P-1;U r=R|bit(i);bool valid=true;if(pc(r)>=3)for(U e:hyper)if((e&r)==e){valid=false;break;}if(valid){U v=safeRec(P&~hard[i],r,rem-1,hard,hyper);if(v)return v;}if(pc(P)<rem)return 0;}return 0;
 }
 U hasSafe(U S){
  if(pc(S)<target)return 0;array<U,64> hard{};vector<U> hyper;for(U B:balls){U J=S&B;int k=pc(J);if(k==2){int i=ct(J),j=ct(J&(J-1));hard[i]|=bit(j);hard[j]|=bit(i);}else if(k>=3&&k<=target)hyper.push_back(J);}
  U P=S&~anchors;while(P){int i=ct(P);P&=P-1;if(hard[i]&anchors)continue;U R=anchors|bit(i);bool ok=true;for(U e:hyper)if((e&R)==e){ok=false;break;}if(ok&&pc(R)==target)return R;}
  return safeRec(S,0,target,hard,hyper);
 }
 bool cover(U S,int k,vector<int>& out){
  if(!S)return true;if(!k)return false;if(pc(S)<=k){while(S){int i=ct(S);Ball B=cb[i][0];out.push_back(B.center);S&=~B.mask;}return true;}
  int mx=0;for(Ball B:coverballs)mx=max(mx,pc(B.mask&S));if(mx*k<pc(S))return false;
  int best=1000000;U Q=S;vector<Ball> opts;while(Q){int i=ct(Q);Q&=Q-1;vector<Ball> cur;for(Ball B:cb[i]){U T=B.mask&S;if(pc(T)+mx*(k-1)>=pc(S))cur.push_back({T,B.center});}if((int)cur.size()<best){best=cur.size();opts=move(cur);if(best==0)return false;if(best==1)break;}}
  sort(opts.begin(),opts.end(),[](Ball a,Ball b){int x=pc(a.mask),y=pc(b.mask);return x==y?a.mask<b.mask:x>y;});opts.erase(std::unique(opts.begin(),opts.end(),[](Ball a,Ball b){return a.mask==b.mask;}),opts.end());for(Ball B:opts){out.push_back(B.center);if(cover(S&~B.mask,k-1,out))return true;out.pop_back();}return false;
 }
 bool greedy(U S,int k,vector<int>& out){while(S&&k--){Ball best{0,0};int z=0;for(Ball B:coverballs){int v=pc(B.mask&S);if(v>z){z=v;best=B;}}assert(z);out.push_back(best.center);S&=~best.mask;}if(!S)return true;out.clear();return false;}
 void dfs(U S,U P){
  ++nodes;U R=hasSafe(S);if(R){cout<<"S "<<R<<"\n";++leaves;return;}
  U Q=P;while(Q){int i=ct(Q);Q&=Q-1;for(U f:forbid[i])if((f&S)==f){P&=~bit(i);cout<<"F "<<i<<" "<<f<<"\n";break;}}
  vector<int> out;if(greedy((S|P)&~omit,cap,out)||cover((S|P)&~omit,cap,out)){cout<<"C "<<out.size();for(int y:out)cout<<" "<<y;cout<<"\n";++leaves;return;}
  if(!P){cout<<"FAIL "<<S<<"\n";exit(1);}int idx=ct(P);
  if(equi){long long best=-1;Q=P;while(Q){int i=ct(Q);Q&=Q-1;long long score=0;for(U f:forbid[i])if(!(f&~(S|P))){int left=pc(f&P);score+=left==1?1000:left==2?20:1;}if(score>best){best=score;idx=i;}}}
  U b=bit(idx);P&=~b;cout<<"B "<<idx<<"\n";dfs(S|b,P);dfs(S,P);
 }
 void run(){dfs(anchors,all&~anchors);cout<<"END "<<nodes<<" "<<leaves<<"\n";}
};
int main(){
 for(int t=0;t<=2;t++){int D=15,E=((1<<t)-1)|(((1<<(4-t))-1)<<4);set<int> seen;for(int c=0;c<10;c++){int cl=((D>>c)&1)+2*((E>>c)&1);if(!seen.insert(cl).second)continue;vector<int> W={0,D,E};for(int i=0;i<10;i++)for(int j=i+1;j<10;j++){int x=(1<<i)|(1<<j);if(((x>>c)&1)||(x&D)==x||(x&E)==x)W.push_back(x);}cout<<"LOCAL "<<t<<" "<<c<<"\n";Search(W,3,4,3,false).run();}}
 vector<vector<int>> AA={{0,15,51,60},{0,15,51,85},{0,15,51,195}};
 for(int m=0;m<3;m++){auto A=AA[m],W=A;for(int v=0;v<1024;v++){if(pc(v)%2||find(A.begin(),A.end(),v)!=A.end())continue;vector<int> rec;for(int a:A)if(pc(v^a)<=2)rec.push_back(a);if(rec.empty())continue;if(rec.size()==1){bool ok=true;for(int a:A)if(a!=rec[0]&&pc(v^a)!=4)ok=false;if(!ok)continue;}W.push_back(v);}cout<<"EQUI "<<m<<"\n";Search(W,4,5,7,true).run();}
}
