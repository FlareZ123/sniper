#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
#include <unordered_map>
using namespace std;
using U=__uint128_t;using W=uint64_t;
U bit(int i){return U(1)<<i;}int low(U a){assert(a);return W(a)?countr_zero(W(a)):64+countr_zero(W(a>>64));}int count(U a){return popcount(W(a))+popcount(W(a>>64));}bool single(U a){return a&&!(a&(a-1));}
W mix(W x){x^=x>>30;x*=0xbf58476d1ce4e5b9ull;x^=x>>27;x*=0x94d049bb133111ebull;return x^(x>>31);}
struct Sig{vector<U> ban,edge;U one=0;auto operator<=>(const Sig&)const=default;};
struct Tac{U win=0;array<U,81> next{};bool done=false;};
struct Key{U x,o;int s,r;bool operator==(const Key&)const=default;};struct Hash{size_t operator()(const Key&k)const{return mix(W(k.x))^rotl(mix(W(k.x>>64)),11)^rotl(mix(W(k.o)),23)^rotl(mix(W(k.o>>64)),37)^mix(k.s*8+k.r);}};
struct Mixed{U in;vector<int> out;};
struct Game{
 U P=0;vector<int> order,near;vector<U> lit;array<vector<U>,81*81> other;vector<Mixed> mixed;vector<Sig> sigs;map<Sig,int> seen;array<int,208> one{};array<array<int,208>,208> two{};array<vector<int>,36> farNext;array<vector<int>,208> nearNext;
 unordered_map<Key,bool,Hash> memo;uint64_t calls=0;
 Game(){
 for(int i=0;i<9;i++)for(int j=0;j<9;j++){if((i>=2&&i<=6&&j>=2&&j<=6)||((i==0||i==8)&&j>=2&&j<=6&&j%2==0)||((j==0||j==8)&&i>=2&&i<=6&&i%2==0))P|=bit(i*9+j);order.push_back(i*9+j);}assert(count(P)==37);
 int nearid[17][17];for(auto& r:nearid)for(int&x:r)x=-1;for(int i=0;i<17;i++)for(int j=0;j<17;j++)if(i>=9||j>=9){nearid[i][j]=near.size();near.push_back(17*i+j);}
 for(int d=1;d<17;d++)for(int i=0;i+d<17;i++)for(int j=0;j+d<17;j++){U mask=0;vector<int> out;for(auto [a,b]:{pair{i,j},pair{i+d,j},pair{i,j+d},pair{i+d,j+d}}){if(a<9&&b<9)mask|=bit(9*a+b);else out.push_back(nearid[a][b]);}if(out.empty()){lit.push_back(mask);for(U u=mask;u;u&=u-1)for(U v=u&(u-1);v;v&=v-1){int a=low(u),b=low(v);U rem=mask^bit(a)^bit(b);other[a*81+b].push_back(rem);other[b*81+a].push_back(rem);}}else if(mask)mixed.push_back({mask,out});}
 stable_sort(order.begin(),order.end(),[&](int a,int b){int x=0,y=0;for(U s:lit){x+=!!(s&bit(a));y+=!!(s&bit(b));}return x>y;});
 get({});for(int i=0;i<208;i++)one[i]=get(signature(i,-1));for(int i=0;i<208;i++)for(int j=0;j<i;j++)two[i][j]=two[j][i]=get(signature(i,j));
 for(int q=0;q<208;q++){for(int k=0;k<208;k++)if(k!=q)nearNext[q].push_back(two[q][k]);nearNext[q].push_back(one[q]);}
 for(int t=0;t<36;t++){auto& v=farNext[t];v.push_back(0);for(int q=0;q<208;q++)v.push_back(one[q]);for(int c=0;c<81;c++){int i=c/9,j=c%9;bool ok=(t>=1&&t<=9&&i==t-1)||(t>=10&&t<=18&&j==t-10)||(t>=19&&i-j==t-27);if(ok){Sig s;s.one=bit(c);v.push_back(get(s));for(int q=0;q<208;q++){int a=near[q]/17,b=near[q]%17;if((a==i&&a+abs(b-j)>=17)||(b==j&&b+abs(a-i)>=17)){s=sigs[one[q]];s.one|=bit(c);int k=get(s);v.push_back(k);nearNext[q].push_back(k);}}}}sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());}
 for(auto&v:nearNext){sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());}
 cerr<<"setup signatures="<<sigs.size()<<endl;
 }
 int get(Sig s){auto [it,new_]=seen.emplace(s,sigs.size());if(new_)sigs.push_back(move(s));return it->second;}
 Sig signature(int a,int b){Sig s;for(auto& z:mixed){int k=0;for(int q:z.out)k+=(q==a||q==b);if(count(z.in)==2){if(k==1)s.ban.push_back(z.in);else if(k==2)s.edge.push_back(z.in);}else if(count(z.in)==1&&k==2)s.one|=z.in;}for(auto*v:{&s.ban,&s.edge}){sort(v->begin(),v->end());v->erase(unique(v->begin(),v->end()),v->end());}return s;}
 Tac tactics(U x,U o){Tac t;for(U u=x;u;u&=u-1)for(U v=u&(u-1);v;v&=v-1)for(U z:other[low(u)*81+low(v)]){if(z&o)continue;U a=z&~x;if(!a)t.done=true;else if(single(a))t.win|=a;else{int i=low(a),j=low(a&(a-1));t.next[i]|=bit(j);t.next[j]|=bit(i);}}return t;}
 bool safe(U x,U o,int sid){auto t=tactics(o,x);if(t.done||t.win)return false;const auto& s=sigs[sid];if(s.one&o)return false;for(U z:s.ban)if((z&o)==z)return false;for(U z:s.edge)if((z&o)==z||((z&o)&&!(z&x)))return false;return true;}
 bool pure(U x,U o,int r,int sid){++calls;Key k{x,o,sid,r};if(auto it=memo.find(k);it!=memo.end())return it->second;auto t=tactics(x,o);if(t.win&P)return true;if(r<=1)return false;auto finish=[&](bool a){memo.emplace(k,a);return a;};for(int c:order)if(P&~(x|o)&bit(c)){U y=x|bit(c),z=t.next[c]|t.win;if(!z||(z&~P)||!safe(y,o,sid))continue;if(!single(z))return finish(true);if(r>=3&&pure(y,o|z,r-1,sid))return finish(true);}return finish(false);}
 bool onequiet(U x,U o,int r,int sid,const vector<int>& ext){if(pure(x,o,r,sid))return true;auto t=tactics(x,o);for(int c:order)if((P&~(x|o)&bit(c))&&!(t.next[c]|t.win)&&safe(x|bit(c),o,sid)){U y=x|bit(c);bool ok=true;for(int d:order)if(!((y|o)&bit(d))&&!pure(y,o|bit(d),r-1,sid)){ok=false;break;}if(!ok)continue;for(int k:ext)if(!pure(y,o,r-1,k)){ok=false;break;}if(ok)return true;}return false;}
 bool root(int b,const vector<int>& ext){U x=bit(40)|bit(b);for(int sid:ext)if(!pure(x,0,5,sid))return false;for(int d:order)if(!(x&bit(d))&&!onequiet(x,bit(d),5,0,ext))return false;return true;}
 bool farroot(int b,int t){return root(b,farNext[t]);}
 vector<int> clipped(int t,int margin){vector<int> v{0};for(int q=0;q<208;q++)v.push_back(one[q]);for(int c=0;c<81;c++){int i=c/9,j=c%9;bool ok=(t>=1&&t<=9&&i==t-1&&j>=i-margin)||(t>=10&&t<=18&&j==t-10&&i>=j-margin);if(ok){Sig s;s.one=bit(c);v.push_back(get(s));for(int q=0;q<208;q++){int a=near[q]/17,b=near[q]%17;if((a==i&&a+abs(b-j)>=17)||(b==j&&b+abs(a-i)>=17)){s=sigs[one[q]];s.one|=bit(c);v.push_back(get(s));}}}}sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());return v;}
};
int main(){Game g;for(int b:{32,48,30,50}){g.memo.clear();W v=0;for(int t=0;t<36;t++)if(g.farroot(b,t))v|=W(1)<<t;cout<<"b="<<b<<" good="<<popcount(v)<<" missing";for(int t=0;t<36;t++)if(!(v>>t&1))cout<<" "<<t;cout<<" calls="<<g.calls<<endl; W expected=(W(1)<<36)-1; for(int t: (b==32?vector<int>{4,5,14,15,26}:b==48?vector<int>{5,6,13,14,28}:b==30?vector<int>{4,5,13,14,26,28}:vector<int>{5,6,14,15,26,28}))expected^=W(1)<<t; assert(v==expected);} for(auto [b,t]:{pair{32,14},pair{32,15},pair{48,5},pair{48,6}}){g.memo.clear();auto v=g.clipped(t,0);bool pass=g.root(b,v);cout<<"clipped b="<<b<<" t="<<t<<" PASS="<<pass<<endl;assert(pass);}}
