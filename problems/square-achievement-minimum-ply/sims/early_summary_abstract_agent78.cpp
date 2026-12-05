#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <unordered_map>
#include <vector>
using namespace std;
using U=__uint128_t;using W=uint64_t;using AC=vector<U>;
const U S=(U(1)<<81)-1,neutral=U(1)<<81,HU=S|neutral;
U bit(int i){return U(1)<<i;}int low(U a){assert(a);return W(a)?countr_zero(W(a)):64+countr_zero(W(a>>64));}int count(U a){return popcount(W(a))+popcount(W(a>>64));}bool single(U a){return a&&!(a&(a-1));}
W mix(W x){x^=x>>30;x*=0xbf58476d1ce4e5b9ull;x^=x>>27;x*=0x94d049bb133111ebull;return x^(x>>31);}
void insert(AC& a,U x){if(!x)return;for(U y:a)if((x&y)==x)return;a.erase(remove_if(a.begin(),a.end(),[&](U y){return (x&y)==y;}),a.end());a.push_back(x);}
AC meet(const AC&a,const AC&b){AC c;for(U x:a)for(U y:b)insert(c,x&y);return c;}
bool contains(const AC&a,U x){for(U y:a)if((x&y)==x)return true;return false;}
struct Sig{vector<U> ban,edge;U one=0;auto operator<=>(const Sig&)const=default;};
struct Tac{U win=0;array<U,81> next{};bool done=false;};
struct Key{U x,o;int s,r;bool operator==(const Key&)const=default;};struct Hash{size_t operator()(const Key&k)const{return mix(W(k.x))^rotl(mix(W(k.x>>64)),11)^rotl(mix(W(k.o)),23)^rotl(mix(W(k.o>>64)),37)^mix(k.s*8+k.r);}};
struct Mixed{U in;vector<int> out;};
struct Game{
 U P=0,F;int m,board;vector<int> order,near,far;vector<U> lit;array<vector<U>,81*81> other;vector<Mixed> mixed;vector<Sig> sigs;map<Sig,int> seen;array<int,208> one{};array<array<int,208>,208> two{};vector<vector<U>> nearH;vector<U> bothH;array<U,208> nearUnion{};
 unordered_map<Key,AC,Hash> memo;uint64_t calls=0;
 Game(int n):board(n){
  for(int i=0;i<9;i++)for(int j=0;j<9;j++){if((i>=2&&i<=6&&j>=2&&j<=6)||((i==0||i==8)&&j>=2&&j<=6&&j%2==0)||((j==0||j==8)&&i>=2&&i<=6&&i%2==0))P|=bit(i*9+j);order.push_back(i*9+j);}assert(count(P)==37);
  int nearid[17][17];for(auto& r:nearid)for(int&x:r)x=-1;for(int i=0;i<17;i++)for(int j=0;j<17;j++)if(i>=9||j>=9){nearid[i][j]=near.size();near.push_back(17*i+j);}assert(near.size()==208);
  for(int d=1;d<17;d++)for(int i=0;i+d<17;i++)for(int j=0;j+d<17;j++){U mask=0;vector<int> out;for(auto [a,b]:{pair{i,j},pair{i+d,j},pair{i,j+d},pair{i+d,j+d}}){if(a<9&&b<9)mask|=bit(9*a+b);else out.push_back(nearid[a][b]);}if(out.empty()){lit.push_back(mask);for(U u=mask;u;u&=u-1)for(U v=u&(u-1);v;v&=v-1){int a=low(u),b=low(v);U rem=mask^bit(a)^bit(b);other[a*81+b].push_back(rem);other[b*81+a].push_back(rem);}}else if(mask)mixed.push_back({mask,out});}
  stable_sort(order.begin(),order.end(),[&](int a,int b){int x=0,y=0;for(U s:lit){x+=!!(s&bit(a));y+=!!(s&bit(b));}return x>y;});
  get({});for(int i=0;i<208;i++)one[i]=get(signature(i,-1));for(int i=0;i<208;i++)for(int j=0;j<i;j++)two[i][j]=two[j][i]=get(signature(i,j));
  if(n==0){m=36;nearH.assign(m,vector<U>(208,neutral));bothH.assign(m,neutral);for(int t=0;t<m;t++)for(int c=0;c<81;c++){int i=c/9,j=c%9;bool ok=(t>=1&&t<=9&&i==t-1)||(t>=10&&t<=18&&j==t-10)||(t>=19&&i-j==t-27);if(ok){bothH[t]|=bit(c);for(int q=0;q<208;q++){int a=near[q]/17,b=near[q]%17;if((a==i&&a+abs(b-j)>=17)||(b==j&&b+abs(a-i)>=17))nearH[t][q]|=bit(c);}}}}
  else{vector<int> ext;vector<int> id(n*n,-1);for(int q:near)ext.push_back((q/17)*n+q%17);for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(max(i,j)>=17){far.push_back(i*n+j);ext.push_back(i*n+j);}for(int k=0;k<(int)ext.size();k++)id[ext[k]]=k;m=far.size();assert(m<128);int e=ext.size();vector<vector<U>> h(e,vector<U>(e));for(int d=1;d<n;d++)for(int i=0;i+d<n;i++)for(int j=0;j+d<n;j++){U mask=0;vector<int> out;for(auto [a,b]:{pair{i,j},pair{i+d,j},pair{i,j+d},pair{i+d,j+d}}){if(a<9&&b<9)mask|=bit(9*a+b);else out.push_back(id[a*n+b]);}if(count(mask)==1)for(int a:out)for(int b:out)if(a!=b)h[a][b]|=mask;}
   nearH.assign(m,vector<U>(208,neutral));bothH.assign(m,neutral);for(int t=0;t<m;t++){for(int q=0;q<208;q++){assert(count(h[208+t][q])<=1);nearH[t][q]|=h[208+t][q];}for(int q=0;q<m;q++)if(t!=q){assert(count(h[208+t][208+q])<=1);bothH[t]|=h[208+t][208+q];}}}
  F=bit(m)-1;for(int q=0;q<208;q++){nearUnion[q]=neutral;for(int t=0;t<m;t++)nearUnion[q]|=nearH[t][q];}cerr<<"setup board="<<board<<" far="<<m<<" literal="<<lit.size()<<" signatures="<<sigs.size()<<endl;
 }
 int get(Sig s){auto [it,new_]=seen.emplace(s,sigs.size());if(new_)sigs.push_back(move(s));return it->second;}
 Sig signature(int a,int b){Sig s;for(auto& z:mixed){int k=0;for(int q:z.out)k+=(q==a||q==b);if(count(z.in)==2){if(k==1)s.ban.push_back(z.in);else if(k==2)s.edge.push_back(z.in);}else if(count(z.in)==1&&k==2)s.one|=z.in;}for(auto*v:{&s.ban,&s.edge}){sort(v->begin(),v->end());v->erase(unique(v->begin(),v->end()),v->end());}return s;}
 Tac tactics(U x,U o){Tac t;for(U u=x;u;u&=u-1)for(U v=u&(u-1);v;v&=v-1)for(U z:other[low(u)*81+low(v)]){if(z&o)continue;U a=z&~x;if(!a)t.done=true;else if(single(a))t.win|=a;else{int i=low(a),j=low(a&(a-1));t.next[i]|=bit(j);t.next[j]|=bit(i);}}return t;}
 bool safe(U x,U o,int sid){auto t=tactics(o,x);if(t.done||t.win)return false;const auto& s=sigs[sid];if(s.one&o)return false;for(U z:s.ban)if((z&o)==z)return false;for(U z:s.edge)if((z&o)==z||((z&o)&&!(z&x)))return false;return true;}
 const AC& pure(U x,U o,int r,int sid){++calls;Key k{x,o,sid,r};if(auto it=memo.find(k);it!=memo.end())return it->second;AC a;auto t=tactics(x,o);if(r>=1&&(t.win&P))a={HU};else if(r>=2)for(int c:order)if(P&~(x|o)&bit(c)){U y=x|bit(c),z=t.next[c]|t.win;if(!z||(z&~P)||!safe(y,o,sid))continue;U good=HU&~o;if(!single(z))insert(a,good);else if(r>=3)for(U b:pure(y,o|z,r-1,sid))insert(a,good&b);if(a.size()==1&&a[0]==HU)break;}return memo.emplace(k,move(a)).first->second;}
 bool pk(U x,U o,int r,int sid){return contains(pure(x,o,r,sid),neutral);}
 AC conv(const AC& a,int nearq,U target){AC b;for(U z:a){U v=0;for(U f=target;f;f&=f-1){int t=low(f);U h=nearq<0?bothH[t]:nearH[t][nearq];if((z&h)==h)v|=bit(t);}insert(b,v);}return b;}
 bool known(U x,U o,int r,int q){int sid=q<0?0:one[q];if(pk(x,o,r,sid))return true;auto t=tactics(x,o);for(int c:order)if((P&~(x|o)&bit(c))&&!(t.next[c]|t.win)&&safe(x|bit(c),o,sid)){U y=x|bit(c);bool ok=true;for(int d:order)if(!((y|o)&bit(d))&&!pk(y,o|bit(d),r-1,sid)){ok=false;break;}if(!ok)continue;if(!contains(pure(y,o,r-1,sid),q<0?neutral:nearUnion[q]))continue;for(int j=0;j<208;j++)if(j!=q&&!pk(y,o,r-1,q<0?one[j]:two[q][j])){ok=false;break;}if(ok)return true;}return false;}
 AC unknown(U x,U o,int r,U target){if(pk(x,o,r,0))return {target};AC a;auto t=tactics(x,o);for(int c:order)if((P&~(x|o)&bit(c))&&!(t.next[c]|t.win)&&safe(x|bit(c),o,0)){U y=x|bit(c);bool ok=true;for(int d:order)if(!((y|o)&bit(d))&&!pk(y,o|bit(d),r-1,0)){ok=false;break;}if(!ok)continue;AC b=conv(pure(y,o,r-1,0),-1,target);for(int q=0;q<208&&!b.empty();q++)b=meet(b,conv(pure(y,o,r-1,one[q]),q,target));for(U z:b)insert(a,z);if(contains(a,target))return {target};}return a;}
 AC hidden(int c,U target){U x=bit(40)|bit(c);AC a=conv(pure(x,0,5,0),-1,target);for(int q=0;q<208&&!a.empty();q++)a=meet(a,conv(pure(x,0,5,one[q]),q,target));for(int d:order)if(!(x&bit(d))&&!a.empty())a=meet(a,unknown(x,bit(d),5,target));return a;}
 bool visible(int v){int q=v>=81?v-81:-1;U o=q<0?bit(v):0;for(int c:order)if(P&~(bit(40)|o)&bit(c)){U x=bit(40)|bit(c);if(q<0){if(!contains(unknown(x,o,5,F),F))continue;}else if(!contains(conv(pure(x,0,5,one[q]),q,F),F))continue;bool ok=true;for(int d:order)if(!((x|o)&bit(d))&&!known(x,o|bit(d),5,q)){ok=false;break;}if(!ok)continue;for(int j=0;j<208;j++)if(j!=q){if(q<0?!known(x,o,5,j):!pk(x,0,5,two[q][j])){ok=false;break;}}if(ok)return true;}return false;}
};
int main(int argc,char**argv){int n=atoi(argv[1]);Game g(n);if(n==0){U A=0xfc3ff9fafULL,B=0xfd57eefd7ULL&~A,C=g.F&~(A|B);assert((C&~0xfebff1fcfULL)==0);for(auto[c,m]:{pair{39,A},pair{22,B},pair{30,C}}){g.memo.clear();auto a=g.hidden(c,m);cout<<"hidden c="<<c<<" count="<<count(m)<<" pass="<<contains(a,m)<<endl;if(!contains(a,m))return 1;}for(int v=0;v<289;v++)if(v!=40){g.memo.clear();if(!g.visible(v)){cout<<"visible fail "<<v<<endl;return 1;}}cout<<"ALL abstract visible and hidden PASS calls="<<g.calls<<endl;return 0;}
 vector<pair<int,AC>> a;for(int c:g.order)if((g.P&bit(c))&&c!=40){g.memo.clear();auto b=g.hidden(c,g.F);cout<<"c="<<c<<" maximal classes="<<b.size()<<" sizes";for(U z:b)cout<<' '<<count(z);cout<<endl;for(auto&[d,cs]:a)for(U x:cs)for(U y:b)if((x|y)==g.F){cout<<"TWO COVER "<<d<<' '<<c<<" first="<<count(x)<<" second="<<count(g.F&~x)<<" second cells:";for(int t=0;t<g.m;t++)if(!(x&bit(t)))cout<<' '<<g.far[t]/n<<','<<g.far[t]%n;cout<<" calls="<<g.calls<<endl;return 0;}a.push_back({c,move(b)});}cout<<"NO TWO COVER in tested menu\n";return 2;}
