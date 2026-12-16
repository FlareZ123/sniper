// Agent29: B17 read, exactly three early message classes, no later summary.
#define main prior_uniform_main
#include "uniform13-agent29.cpp"
#undef main
using V=vector<U>;
struct K{U x,o;int r,s;bool operator==(const K&)const=default;};
struct H{size_t operator()(const K&k)const{return mix(W(k.x))^rotl(mix(W(k.x>>64)),11)^rotl(mix(W(k.o)),23)^rotl(mix(W(k.o>>64)),37)^mix(k.s*8+k.r);}};
struct Solver{
 Game g;U p;const U FULL=(U(1)<<82)-1,neutral=U(1)<<81;const W F=(W(1)<<36)-1;
 array<U,36> profiles{};array<U,208> nearHaz{};array<array<int,208>,208> pair{};
 unordered_map<K,V,H> memo;
 uint64_t calls=0, knowncalls=0, unknowncalls=0;
 Solver():g(20){p=0;for(int i=0;i<9;i++)for(int j=0;j<9;j++)if((i>=2&&i<=6&&j>=2&&j<=6)||((i==0||i==8)&&j>=2&&j<=6&&j%2==0)||((j==0||j==8)&&i>=2&&i<=6&&i%2==0))p|=bit(i*9+j);g.P=p;g.strong=true;++g.gen;
  map<Sig,int> seen;for(int k:g.twos)seen[g.states[k].s]=k;
  for(int i=0;i<208;i++)for(int j=0;j<208;j++)if(i!=j)pair[i][j]=seen.at(g.signature(g.out[i],g.out[j]));
  for(int t=0;t<36;t++)for(int c=0;c<81;c++){int x=c/9,y=c%9;if(t&&((t<=9&&x==t-1)||(t>9&&t<=18&&y==t-10)||(t>18&&x-y==t-27)))profiles[t]|=bit(c);}
  for(int i=0;i<208;i++)for(int c=0;c<81;c++){int a=g.out[i]/17,b=g.out[i]%17,x=c/9,y=c%9;if((a==x&&a+abs(b-y)>=17)||(b==y&&b+abs(a-x)>=17))nearHaz[i]|=bit(c);}
 }
 bool safe(U x,U o,int sid){auto t=g.tactics(o,x);if(t.done||t.win)return false;auto&s=g.states[sid].s;if(s.one&o)return false;for(U e:s.forbid)if((e&o)==e)return false;for(U e:s.edge)if((e&o)==e||(single(e&o)&&!(e&x)))return false;return true;}
 static void ins(V&v,U m){if(!m)return;for(U a:v)if((a&m)==m)return;v.erase(remove_if(v.begin(),v.end(),[&](U a){return(a&m)==a;}),v.end());v.push_back(m);}
 static bool cover(const V&v,U target,int k=2){for(U a:v)if((a&target)==target)return true;if(k>=2)for(int i=0;i<(int)v.size();i++)for(int j=0;j<i;j++)if(((v[i]|v[j])&target)==target)return true;if(k>=3)for(int i=0;i<(int)v.size();i++)for(int j=0;j<i;j++)for(int l=0;l<j;l++)if(((v[i]|v[j]|v[l])&target)==target)return true;return false;}
 const V& pure(U x,U o,int r,int sid){++calls;K k{x,o,r,sid};if(auto it=memo.find(k);it!=memo.end())return it->second;V v;auto tx=g.tactics(x,o);if(r>=1&&(tx.win&p)){v={FULL};}else if(r>=2){for(int c:g.order)if(p&~(x|o)&bit(c)){U t=tx.next[c]|tx.win;if(!t||(t&~p)||!safe(x|bit(c),o,sid))continue;U a=FULL&~o;if(!single(t))ins(v,a);else if(r>=3)for(U z:pure(x|bit(c),o|t,r-1,sid))ins(v,a&z);if(v.size()==1&&v[0]==FULL)break;}}
 return memo.emplace(k,move(v)).first->second;}
 bool pureKnown(U x,U o,int r,int sid){return !pure(x,o,r,sid).empty();}
 U haz(W profileset,U allowed=all){U m=neutral;for(int t=0;t<36;t++)if(profileset>>t&1)m|=profiles[t]&allowed;return m;}
 V convert(const V&v,U allowed,W target){V r;for(U a:v){W m=0;for(int t=0;t<36;t++)if(target>>t&1){U h=neutral|(profiles[t]&allowed);if((a&h)==h)m|=W(1)<<t;}ins(r,m);}return r;}
 V intersect(const V&v,const V&w){V a;for(U m:v)for(U n:w)ins(a,m&n);return a;}
 // Known exterior locations (zero or one); an O3 hidden outside B17 is not summarized.
 bool known(U x,U o,int r,int near=-1){++knowncalls;int sid=near<0?0:g.ones[near];if(pureKnown(x,o,r,sid))return true;auto tx=g.tactics(x,o);for(int c:g.order)if(p&~(x|o)&bit(c)){U t=tx.next[c]|tx.win,y=x|bit(c);if(t||!safe(y,o,sid))continue;bool ok=true;for(int d:g.order)if(!( (y|o)&bit(d)))if(!pureKnown(y,o|bit(d),r-1,sid)){ok=false;break;}if(!ok)continue;
  // Far O3: when near already exists, all feasible singleton hazards must be survived without more information.
  if(near>=0){if(!cover(pure(y,o,r-1,sid),neutral|nearHaz[near],1))continue;}else if(!pureKnown(y,o,r-1,0))continue;
  for(int j=0;j<208;j++)if(j!=near){int s=near<0?g.ones[j]:pair[near][j];if(!pureKnown(y,o,r-1,s)){ok=false;break;}}if(ok)return true;
 }return false;}
 // One far exterior; O3 can become visible in B17 or remain hidden. Late message selects a complete robust plan.
 V unknown(U x,U o,int r,W target,int cap){++unknowncalls;V out;if(pureKnown(x,o,r,0))return {target};auto tx=g.tactics(x,o);for(int c:g.order)if(p&~(x|o)&bit(c)){U t=tx.next[c]|tx.win,y=x|bit(c);if(t||!safe(y,o,0))continue;bool ok=true;for(int d:g.order)if(!((y|o)&bit(d)))if(!pureKnown(y,o|bit(d),r-1,0)){ok=false;break;}if(!ok)continue;
  V v=convert(pure(y,o,r-1,0),all,target);if(v.empty())continue;
  for(int j=0;j<208&&!v.empty();j++)v=intersect(v,convert(pure(y,o,r-1,g.ones[j]),nearHaz[j],target));
  for(U z:v)ins(out,z);if(cover(out,target,cap))return out;
 }return out;}
 bool farAfter2(U x,int near,W target,int cap){int sid=near<0?0:g.ones[near];return cover(pure(x,0,5,sid),haz(target,near<0?all:nearHaz[near]),cap);}
 bool oneFar(U x,U o,W target,int cap){return cover(unknown(x,o,5,target,cap),target,cap);}
 bool hidden(int c,W target,int cap){U x=bit(40)|bit(c);if(!farAfter2(x,-1,target,cap)){cout<<"hidden c="<<c<<" both far fail"<<endl;return false;}for(int d=0;d<208;d++)if(!farAfter2(x,d,target,cap)){cout<<"hidden c="<<c<<" near="<<d<<" fail"<<endl;return false;}for(int d:g.order)if(!(x&bit(d)))if(!oneFar(x,bit(d),target,cap)){cout<<"hidden c="<<c<<" inner="<<d<<" fail"<<endl;return false;}cout<<"HIDDEN PASS c="<<c<<" profiles="<<popcount(target)<<" cap="<<cap<<endl;return true;}
 bool visible(int o,int cap){int near=o>=81?o-81:-1;U ob=near<0?bit(o):0;for(int c:g.order)if(p&~(bit(40)|ob)&bit(c)){U x=bit(40)|bit(c);if(near<0){if(!oneFar(x,ob,F,cap))continue;}else if(!farAfter2(x,near,F,cap))continue;
  bool ok=true;for(int d:g.order)if(!((x|ob)&bit(d)))if(!known(x,ob|bit(d),5,near)){ok=false;break;}if(!ok)continue;
  for(int j=0;j<208;j++)if(j!=near){if(near<0){if(!known(x,ob,5,j)){ok=false;break;}}else if(!pureKnown(x,0,5,pair[near][j])){ok=false;break;}}if(ok){cout<<"VISIBLE PASS o="<<o<<" c="<<c<<endl;return true;}}
 cout<<"VISIBLE FAIL o="<<o<<endl;return false;}
};
int main(){Solver s;W A=0xfc3ff9fafULL,B=0xfd57eefd7ULL&~A,C=s.F&~(A|B);assert((C&~0xfebff1fcfULL)==0);bool ok=true;for(auto [c,m]:{pair{39,A},pair{22,B},pair{30,C}}){s.memo.clear();ok&=s.hidden(c,m,1);}for(int o=0;o<289;o++)if(o!=40){s.memo.clear();ok&=s.visible(o,1);if(!ok)break;}cout<<"RESULT "<<ok<<" calls="<<s.calls<<" known="<<s.knowncalls<<" unknown="<<s.unknowncalls<<endl;return !ok;}
