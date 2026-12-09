#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <unordered_map>
using namespace std;
using W=uint64_t;using U=__uint128_t;
W bit(int i){return 1ULL<<i;}U ub(int i){return U(1)<<i;}int idx(W a){return countr_zero(a);}bool single(W a){return a&&!(a&(a-1));}int pc(U x){return popcount(W(x))+popcount(W(x>>64));}
W mix(W x){x^=x>>30;x*=0xbf58476d1ce4e5b9ull;x^=x>>27;x*=0x94d049bb133111ebull;return x^(x>>31);}
struct XT{W win=0;array<W,37> next{};};
struct Key{W x,o;int v;bool operator==(const Key&)const=default;};struct Hash{size_t operator()(const Key&k)const{return mix(k.x)^rotl(mix(k.o),13)^mix(k.v);}};
struct Sq{array<int,4> cells;W p;U far;int f;};
struct Game{
 int n,N;vector<int>P,F,order,visible;array<int,400> pos,fid;vector<W> psq;vector<pair<W,int>> outside;vector<Sq> squares;vector<vector<int>> pairSq,perVis;vector<int> manyFar;U C=0;bool strong=true;unordered_map<Key,bool,Hash> memo;uint64_t calls=0,hits=0;
 Game(int n):n(n),N(n*n),pairSq(N*N),perVis(N){pos.fill(-1);fid.fill(-1);for(int i=0;i<9;i++)for(int j=0;j<9;j++)if((i>=2&&i<=6&&j>=2&&j<=6)||((i==0||i==8)&&j>=2&&j<=6&&j%2==0)||((j==0||j==8)&&i>=2&&i<=6&&i%2==0)){pos[i*n+j]=P.size();P.push_back(i*n+j);}for(int i=0;i<n;i++)for(int j=0;j<n;j++){int q=i*n+j;if(max(i,j)>=17){fid[q]=F.size();F.push_back(q);}else visible.push_back(q);}assert(F.size()<128);for(int d=1;d<n;d++)for(int i=0;i+d<n;i++)for(int j=0;j+d<n;j++){array<int,4> a={i*n+j,(i+d)*n+j,i*n+j+d,(i+d)*n+j+d};W p=0;U f=0;for(int u:a){if(pos[u]>=0)p|=bit(pos[u]);if(fid[u]>=0)f|=ub(fid[u]);}if(popcount(p)==4)psq.push_back(p);else if(popcount(p)==3){int q=-1;for(int u:a)if(pos[u]<0)q=u;outside.push_back({p,q});}int s=squares.size(),k=pc(f);squares.push_back({a,p,f,k});for(int u:a)if(fid[u]<0){if(k>=2)perVis[u].push_back(s);for(int v:a)if(v!=u&&fid[v]<0)pairSq[u*N+v].push_back(s);}if(k>=3)manyFar.push_back(s);}
 for(int i=0;i<37;i++)order.push_back(i);stable_sort(order.begin(),order.end(),[&](int a,int b){int x=0,y=0;for(W s:psq){x+=!!(s&bit(a));y+=!!(s&bit(b));}return x>y;});}
 W enc(const array<int,7>&o,int k){W v=0;for(int i=0;i<k;i++)v|=W(o[i])<<(9*i);return v;}
 array<int,7> add(const array<int,7>&o,int k,int a){auto b=o;int i=k;while(i>0&&b[i-1]>a){b[i]=b[i-1];--i;}b[i]=a;return b;}
 XT tx(W x,W o){XT t;for(W s:psq){if(s&o)continue;W z=s&~x;int p=popcount(z);if(p==1)t.win|=z;else if(p==2){int a=idx(z),b=idx(z&(z-1));t.next[a]|=bit(b);t.next[b]|=bit(a);}}return t;}
 bool ext(W x,const array<int,7>&o,int k){if(!strong)return false;for(auto [s,q]:outside)if((x&s)==s&&find(o.begin(),o.begin()+k,q)==o.begin()+k)return true;return false;}
 bool can(U req,U excl,int h){int k=pc(req);if(k>h||pc(excl)+h>(int)F.size())return false;if(!C||req&C)return true;return k<h&&(C&~excl);}
 int threats(W x,const array<int,7>&o,int v,int h,array<bool,400>* next=nullptr){array<bool,400> om{};for(int i=0;i<v;i++)om[o[i]]=true;int threat=-1;auto accept=[&](int q){if(threat>=0&&threat!=q){threat=-2;return false;}threat=q;return true;};auto examine=[&](int s){auto& a=squares[s];if(a.p&x)return true;int miss=-1;for(int q:a.cells)if(fid[q]<0&&!om[q]){if(miss>=0)return true;miss=q;}if(miss>=0){if(can(a.far,0,h)&&!accept(miss))return false;}else{if(can(a.far,0,h)){threat=-2;return false;}for(int q:a.cells)if(fid[q]>=0&&can(a.far^ub(fid[q]),ub(fid[q]),h)&&!accept(q))return false;}return true;};for(int i=0;i<v;i++)for(int j=0;j<i;j++)for(int s:pairSq[o[i]*N+o[j]])if(!examine(s))return -2;if(h>=2){for(int i=0;i<v;i++)for(int s:perVis[o[i]])if(!examine(s))return -2;if(h>=3)for(int s:manyFar)if(!examine(s))return -2;}
 // Only used for ordering; a visible reply completing a pair of existing O marks is plausible.
 if(next)for(int i=0;i<v;i++)for(int j=0;j<i;j++)for(int s:pairSq[o[i]*N+o[j]])for(int q:squares[s].cells)if(fid[q]<0&&!om[q])(*next)[q]=true;
 return threat;}
 bool win(W x,const array<int,7>&o,int v,int h,int r){++calls;assert(popcount(x)==v+h);W op=0;for(int i=0;i<v;i++)if(pos[o[i]]>=0)op|=bit(pos[o[i]]);auto t=tx(x,op);if(t.win)return true;if(r<=1)return false;array<bool,400> onext{};int th=threats(x,o,v,h,&onext);if(th==-2)return false;W legal=((1ULL<<37)-1)&~(x|op);if(th>=0){if(pos[th]<0)return false;legal&=bit(pos[th]);}if(!legal)return false;Key key{x,enc(o,v),v};if(auto it=memo.find(key);it!=memo.end()){++hits;return it->second;}auto finish=[&](bool a){if(memo.size()<2000000)memo.emplace(key,a);return a;};
 for(int c:order)if((legal&bit(c))&&!ext(x|bit(c),o,v)){W z=t.next[c];if(z&&!single(z))return finish(true);}if(r==2)return finish(false);
 for(int c:order)if((legal&bit(c))&&!ext(x|bit(c),o,v)&&single(t.next[c])){int d=P[idx(t.next[c])];if(win(x|bit(c),add(o,v,d),v+1,h,r-1))return finish(true);}
 if(v+h<=3)for(int c:order)if((legal&bit(c))&&!ext(x|bit(c),o,v)&&!t.next[c]){W y=x|bit(c);if(!win(y,o,v,h+1,r-1))continue;array<bool,400> occ{};for(int i=0;i<v;i++)occ[o[i]]=true;for(W z=y;z;z&=z-1)occ[P[idx(z)]]=true;auto nx=tx(y,op);bool ok=true;for(int pass=0;pass<3&&ok;pass++)for(int d:visible)if(!occ[d]){int p=onext[d]?0:(pos[d]>=0&&nx.next[pos[d]])?1:2;if(p==pass&&!win(y,add(o,v,d),v+1,h,r-1)){ok=false;break;}}if(ok)return finish(true);}
 return finish(false);}
 bool root(int b,U target){C=target;memo.clear();calls=hits=0;W x=bit(pos[4*n+4])|bit(pos[b]);array<int,7> o{};if(!win(x,o,0,2,5)){cout<<"FAIL both hidden calls="<<calls<<endl;return false;}for(int q:visible)if(q!=b&&q!=4*n+4){o[0]=q;if(!win(x,o,1,1,5)){cout<<"FAIL O2="<<q/n<<','<<q%n<<" calls="<<calls<<endl;return false;}}cout<<"PASS X2="<<b/n<<','<<b%n<<" class="<<pc(target)<<" calls="<<calls<<" hits="<<hits<<endl;return true;}
};
int main(int argc,char**argv){int n=atoi(argv[1]);if(n!=18&&n!=19)return 2;Game g(n);U all=ub(g.F.size())-1,C=0;vector<pair<int,int>> cells=n==18?vector<pair<int,int>>{{3,17},{4,17},{14,17},{16,17}}:vector<pair<int,int>>{{3,17},{3,18},{4,17},{4,18},{16,17},{17,3},{17,4},{17,5},{17,16},{17,18},{18,3},{18,17}};for(auto[i,j]:cells){assert(g.fid[i*n+j]>=0);C|=ub(g.fid[i*n+j]);}bool a=n==18?g.root(3*n+5,all^C):g.root(3*n+3,all^C);bool b=n==18?g.root(5*n+3,C):g.root(2*n+2,C);return !(a&&b);}
