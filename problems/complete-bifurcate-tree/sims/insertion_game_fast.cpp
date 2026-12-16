#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
using namespace std;using U=uint64_t;
constexpr int MAX=21;int Q=5,H=20;U mask[MAX+1];uint64_t visits[MAX+1],calls=0,hits=0,lookups=0,budget=1000000000;
U ins(U w,int i,int x){return (w&mask[i])|((U)x<<(3*i))|((w&~mask[i])<<3);}
int at(U w,int i){return (w>>(3*i))&7;}
int forbid(U w,int n,int i){U u=ins(w,i,0);int bad=0;for(int p=1;p*2<=n+1;p++)for(int s=max(0,i-2*p+1);s<=min(i,n+1-2*p);s++){
 int k=(i-s)%p;U diff=((u>>(3*s))^(u>>(3*(s+p))))&mask[p];if((diff&~((U)7<<(3*k)))==0){int other=i+(i-s<p?p:-p);bad|=1<<at(u,other);}}
 return bad;}
int del(U a,U b,int p){U x=(a^b)&mask[p-1],y=(a^(b>>3))&mask[p-1];int hi=x?__builtin_ctzll(x)/3:p-1;int lo=y?(63-__builtin_clzll(y))/3+1:0;return lo<=hi?lo:-1;}
void forbidden_all(U w,int n,array<int,MAX+1>&bad){bad.fill(0);for(int p=1;2*p-1<=n;p++)for(int s=0;s+2*p-1<=n;s++){
 U f=w>>(3*s);U a=f&mask[p-1],b=(f>>(3*(p-1)))&mask[p];int k=del(a,b,p);if(k>=0)bad[s+k]|=1<<at(b,k);
 b=f&mask[p];a=(f>>(3*p))&mask[p-1];k=del(a,b,p);if(k>=0)bad[s+p+k]|=1<<at(b,k);
 }}
U canon(U w,int n){array<int,8>a,b;a.fill(-1);b.fill(-1);U x=0,y=0;int na=0,nb=0;for(int j=0;j<n;j++){int c=at(w,j),d=at(w,n-1-j);if(a[c]<0)a[c]=na++;if(b[d]<0)b[d]=nb++;x|=(U)a[c]<<(3*j);y|=(U)b[d]<<(3*j);}return min(x,y);}
int used(U w,int n){int z=0;for(int i=0;i<n;i++)z=max(z,at(w,i)+1);return z;}
U hash64(U a){a^=a>>30;a*=0xbf58476d1ce4e5b9ULL;a^=a>>27;a*=0x94d049bb133111ebULL;return a^(a>>31);}
struct Map{vector<U>keys;vector<uint16_t>vals;size_t n=0;size_t slot(U k)const{size_t i=hash64(k)&(keys.size()-1);while(keys[i]&&keys[i]!=k)i=(i+1)&(keys.size()-1);return i;}uint16_t get(U w)const{if(keys.empty())return 0xff00;size_t i=slot(w+1);return keys[i]?vals[i]:0xff00;}
 void put_raw(U k,uint16_t v){size_t i=slot(k);if(!keys[i]){keys[i]=k;n++;}vals[i]=v;}
 void put(U w,uint16_t v){if(keys.empty()||n*10>=keys.size()*7){auto a=move(keys);auto b=move(vals);size_t N=max(size_t(16),a.size()*2);keys.assign(N,0);vals.resize(N);n=0;for(size_t i=0;i<a.size();i++)if(a[i])put_raw(a[i],b[i]);}put_raw(w+1,v);}
};Map memo[MAX+1];
int status(U w,int n,int h){if(h==0)return 1;lookups++;uint16_t v=memo[n].get(w);if((v&255)>=h){hits++;return 1;}if((v>>8)<=h){hits++;return -1;}return 0;}
void record(U w,int n,int h,bool win){uint16_t v=memo[n].get(w);if(win)v=(v&0xff00)|max(h,int(v&255));else v=(v&255)|(min(h,int(v>>8))<<8);assert((v&255)<(v>>8));memo[n].put(w,v);}
struct Gap{int i,legal;};
bool survive(U w,int n,int h){if(h==0)return true;calls++;if(calls>budget)throw 1;w=canon(w,n);int st=status(w,n,h);if(st)return st>0;visits[n]++;
 int d=used(w,n),limit=(1<<min(d+1,Q))-1;array<int,MAX+1> bad;forbidden_all(w,n,bad);array<Gap,MAX+1>gs;for(int i=0;i<=n;i++){int legal=limit&~bad[i];if(!legal){record(w,n,1,false);return false;}gs[i]={i,legal};}
 if(h==1){record(w,n,1,true);return true;}
 sort(gs.begin(),gs.begin()+n+1,[&](Gap a,Gap b){int x=__builtin_popcount((unsigned)a.legal),y=__builtin_popcount((unsigned)b.legal);if(x!=y)return x<y;return abs(2*a.i-n)<abs(2*b.i-n);});
 for(int j=0;j<=n;j++){auto g=gs[j];bool ok=false;array<U,8>cs;int cnt=0;for(int x=Q-1;x>=0;x--)if(g.legal>>x&1){U c=canon(ins(w,g.i,x),n+1);int st=status(c,n+1,h-1);if(st>0){ok=true;break;}if(!st)cs[cnt++]=c;}if(ok)continue;
 for(int i=0;i<cnt;i++)if(survive(cs[i],n+1,h-1)){ok=true;break;}
 if(!ok){record(w,n,h,false);return false;}}
 record(w,n,h,true);return true;}
uint64_t checked=0;void validate(U w,int n,int d,int end){array<int,MAX+1>b;forbidden_all(w,n,b);for(int i=0;i<=n;i++)assert(b[i]==forbid(w,n,i));checked++;if(n==end)return;for(int x=0;x<min(d+1,Q);x++)if(!(b[n]>>x&1))validate(ins(w,n,x),n+1,max(d,x+1),end);}
int main(int argc,char**argv){if(argc>1)Q=stoi(argv[1]);if(argc>2)H=stoi(argv[2]);if(argc>3)budget=stoull(argv[3]);for(int i=0;i<=MAX;i++)mask[i]=((U)1<<(3*i))-1;assert(H<=MAX&&Q<=7);if(H==0){validate(0,0,0,12);cout<<"legal-move checks "<<checked<<endl;return 0;}auto t=chrono::steady_clock::now();for(int target=2;target<=H;target++){try{bool w=survive(0,1,target-1);uint64_t m=0,cap=0;for(auto &a:memo){m+=a.n;cap+=a.keys.size();}cout<<"target "<<target<<" "<<(w?"WIN":"LOSE")<<" calls "<<calls<<" hits "<<hits<<" lookups "<<lookups<<" memo "<<m<<" slots "<<cap<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<endl;if(!w)break;}catch(int){cout<<"budget at "<<target<<" calls "<<calls<<" hits "<<hits<<endl;break;}}for(int i=1;i<=H;i++)if(visits[i])cout<<i<<" visits "<<visits[i]<<" memo "<<memo[i].n<<endl;}
