// Exact search for 21 distinct positive points and four distinct negative points,
// with projected signed mass 1 in every fiber of eight prescribed directions.
// g++ -O3 -march=native -std=c++17 DirectionGap8Four.cpp -o check
// ./check --cases ; ./check CASE [FIRST PAST_LAST]
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std; using U=uint32_t; using V=vector<int>;using Neg=array<int,4>;
constexpr U ALL=(1u<<17)-1;
int m(int x){int a=x%17;return a<0?a+17:a;}
int pw(int x,int n){int a=1;while(n-->0)a=m(a*x);return a;}
int invs[17];int inv(int x){assert(m(x));return invs[m(x)];}
U rot(U u,int a){return ((u<<a)|(u>>(17-a)))&ALL;}
struct Mat{int a,b,c,d;array<int,18> perm;int pt(int k)const{int x=k/17,y=k%17;return 17*m(c*y+d*x)+m(a*y+b*x);}};
struct Case{V dirs;vector<Mat> stab;};
vector<Case> cases(){vector<Mat> group;for(int a=0;a<17;a++)for(int b=0;b<17;b++)for(int c=0;c<17;c++)for(int d=0;d<17;d++)if(m(a*d-b*c)&&(a?a:b?b:c?c:d)==1){Mat g{a,b,c,d,{}};for(int x=0;x<18;x++){int u=x==17?a:m(a*x+b),w=x==17?c:m(c*x+d);g.perm[x]=w?m(u*inv(w)):17;}group.push_back(g);}assert(group.size()==4896);set<U> rem;for(U u=0;u<(1u<<18);u++)if(__builtin_popcount(u)==8)rem.insert(u);vector<Case> out;while(!rem.empty()){U z=*rem.begin(),rep=1u<<18;V dirs;for(int x=0;x<18;x++)if(z&(1u<<x))dirs.push_back(x);for(auto &g:group){U w=0;for(int x:dirs)w|=1u<<g.perm[x];rem.erase(w);if((w&3)==3&&(w&(1u<<17)))rep=min(rep,w);}assert(rep<(1u<<18));dirs.clear();for(int x=0;x<18;x++)if(rep&(1u<<x))dirs.push_back(x);vector<Mat> stab;for(auto &g:group){U w=0;for(int x:dirs)w|=1u<<g.perm[x];if(w==rep)stab.push_back(g);}out.push_back({dirs,stab});}return out;}
int diff(int p,int q){return 17*m(p/17-q/17)+m(p%17-q%17);}int scale(int p,int a){return 17*m(a*(p/17))+m(a*(p%17));}
// All translated/dilated four-sets normalized by their smallest lexicographic
// representative over ordered choices of two distinguished negative points.
// Tables make exact normalization cheap.
int difft[289][289], scalet[17][289];
vector<Neg> negative_cases(const Case& c){
 // The first normalized nonzero point is the smallest of the three. Choose
 // the distinguished separation direction minimally within the mask stabilizer.
 bool good[18];for(int s=0;s<18;s++){int v=s==17?1:17+s;good[s]=true;for(auto &g:c.stab){int x=g.pt(v);x=scalet[inv(x/17?x/17:x%17)][x];if(x<v)good[s]=false;}}
 vector<array<int,289>> gt;for(auto &g:c.stab){array<int,289> a;for(int i=0;i<289;i++)a[i]=g.pt(i);gt.push_back(a);}
 vector<Neg> out;
 for(int s=0;s<18;s++)if(good[s]){int v=s==17?1:17+s;for(int w=v+1;w<289;w++)for(int z=w+1;z<289;z++){
 Neg n={0,v,w,z};bool canon=true;
 for(int i=0;i<4&&canon;i++)for(int j=0;j<4&&canon;j++)if(i!=j){int k=-1,l=-1;for(int q=0;q<4;q++)if(q!=i&&q!=j){if(k<0)k=q;else l=q;}
 int dx=difft[n[j]][n[i]],dy=difft[n[k]][n[i]],dz=difft[n[l]][n[i]];
 for(auto &g:gt){int x=g[dx],a=inv(x/17?x/17:x%17);x=scalet[a][x];int y=scalet[a][g[dy]],zz=scalet[a][g[dz]];if(x>y)swap(x,y);if(y>zz)swap(y,zz);if(x>y)swap(x,y);if(Neg{0,x,y,zz}<n){canon=false;break;}}
 }
 if(canon)out.push_back(n);
 }}sort(out.begin(),out.end());assert(adjacent_find(out.begin(),out.end())==out.end());return out;
}
// Orbit mass independently checks the canonicalization coverage. For every
// projective stabilizer representative and ordered images of 0,n[1],
// the scalar and translation are forced, when the directions agree.
uint64_t orbit_mass(const Case& c,const vector<Neg>& ns){
 uint64_t mass=0;uint64_t group=289ull*16*c.stab.size();
 for(auto n:ns){int aut=0;for(auto &g:c.stab){int v=g.pt(n[1]),w=g.pt(n[2]),z=g.pt(n[3]);for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(i!=j){int d=difft[n[j]][n[i]],a=v/17?m((d/17)*inv(v/17)):m((d%17)*inv(v%17));if(!a||scalet[a][v]!=d)continue;int ww=scalet[a][w],zz=scalet[a][z];int W=17*m(ww/17+n[i]/17)+m(ww%17+n[i]%17),Z=17*m(zz/17+n[i]/17)+m(zz%17+n[i]%17);if(find(n.begin(),n.end(),W)!=n.end()&&find(n.begin(),n.end(),Z)!=n.end())aut++;}}
 assert(aut&&group%aut==0);mass+=group/aut;}
 assert(mass==289ull*288*287*286/24);return mass;
}
struct Cap{array<U,5> a={ALL,0,0,0,0};void add(int t){U b=1u<<t;int k=1;while(k<5&&(a[k]&b))k++;assert(k<5);a[k]|=b;}void take(int t){U b=1u<<t;assert(a[0]&b);int k=4;while(!(a[k]&b))k--;a[k]^=b;}};
int binom[18][6];
struct Search{
 array<array<int,17>,7> shift;array<int,17> need;array<U,17> allowed;Neg neg;array<int,21> pts;uint64_t nodes=0,sols=0;int npts=0,caseid;V dirs;
 Search(const V& ds,Neg n,int id):neg(n),caseid(id),dirs(ds){assert(ds.size()==8&&ds.back()==17);need.fill(1);allowed.fill(ALL);for(int k:neg){need[k/17]++;allowed[k/17]&=~(1u<<(k%17));}for(int j=0;j<7;j++)for(int x=0;x<17;x++)shift[j][x]=m(ds[j]*x);}
 void leaf(const array<Cap,7>&cap){for(auto c:cap)for(U a:c.a)assert(!a);assert(npts==21);++sols;auto pp=pts;sort(pp.begin(),pp.end());U mask=0;int idx=16;for(int d=0;d<18;d++){int cnt[17]={};for(int p:pp)cnt[d==17?p/17:m(p%17-d*(p/17))]++;for(int p:neg)cnt[d==17?p/17:m(p%17-d*(p/17))]--;bool ok=true;for(int v:cnt)ok&=v==1;if(ok)mask|=1u<<d;}for(int e=1;e<16&&idx==16;e++)for(int j=0;j<=e;j++){int s=0;for(int p:pp)s+=pw(p/17,j)*pw(p%17,e-j);for(int p:neg)s-=pw(p/17,j)*pw(p%17,e-j);if(m(s))idx=e;}int d=0;while(d<18&&(mask&(1u<<d)))d++;int v=0;if(d<17){for(int p:pp)v+=pw(m(p%17-d*(p/17)),8);for(int p:neg)v-=pw(m(p%17-d*(p/17)),8);}else if(d==17){for(int p:pp)v+=pw(p/17,8);for(int p:neg)v-=pw(p/17,8);}cout<<"SOL "<<caseid<<" mask "<<mask<<" index "<<idx<<" amp "<<m(v)<<" NEG";for(int p:neg)cout<<" "<<p;cout<<" POS";for(int p:pp)cout<<" "<<p;cout<<endl;}
 void choose(U rows,int x,int k,U mb,array<Cap,7> cap){if(!k){rec(rows,cap);return;}for(U u=mb;u;u&=u-1){if(__builtin_popcount(u)<k)break;int y=__builtin_ctz(u);auto c=cap;for(int j=0;j<7;j++){int v=y-shift[j][x];if(v<0)v+=17;c[j].take(v);}pts[npts++]=17*x+y;choose(rows,x,k-1,u&(u-1),c);--npts;}}
 void rec(U rows,const array<Cap,7>& cap){++nodes;if(!rows){leaf(cap);return;}int best=10000,xbest=-1;U mb=0;for(U u=rows;u;u&=u-1){int x=__builtin_ctz(u);U c=allowed[x];for(int j=0;j<7;j++)c&=rot(cap[j].a[0],shift[j][x]);int k=binom[__builtin_popcount(c)][need[x]];if(k<best){best=k;xbest=x;mb=c;if(k<=1)break;}}if(!best)return;choose(rows^(1u<<xbest),xbest,need[xbest],mb,cap);}
 void run(){array<Cap,7> cap;for(int j=0;j<7;j++)for(int k:neg){int t=k%17-shift[j][k/17];if(t<0)t+=17;cap[j].add(t);}rec(ALL,cap);}
};
// Finite consequences of the four normalized signed solutions.
using Shape=pair<Neg,V>;
const array<Shape,4> shapes={{{{0,17,51,187},{8,14,18,24,34,55,61,71,85,108,119,136,166,182,192,203,213,223,238,266,287}},{{0,26,61,271},{3,7,19,23,35,51,55,84,96,116,119,152,166,180,196,216,236,248,260,264,280}},{{0,26,61,201},{3,9,19,25,35,51,57,84,96,116,131,140,153,180,196,202,218,234,245,260,282}},{{0,24,79,86},{7,8,18,22,50,53,68,81,95,96,108,119,150,156,181,196,211,236,242,256,284}}}};
int proj(int p,int d){return d==17?p/17:m(p%17-d*(p/17));}
int moment(const Shape& s,int d,int e){int v=0;for(int p:s.second)v+=pw(proj(p,d),e);for(int p:s.first)v-=pw(proj(p,d),e);return m(v);}
int sumpts(const Neg& n){int x=0,y=0;for(int p:n){x+=p/17;y+=p%17;}return 17*m(x)+m(y);}
Shape trans(const Shape& s,const Mat& g){Shape r=s;for(int& p:r.first)p=g.pt(p);for(int& p:r.second)p=g.pt(p);return r;}
void check_shapes(const vector<Case>& cs){const int cid[]={13,15,15,16},index[]={9,8,9,8};const U masks[]={132015,131543,132055,131943};for(int i=0;i<4;i++){auto s=shapes[i];assert(set<int>(s.first.begin(),s.first.end()).size()==4);assert(set<int>(s.second.begin(),s.second.end()).size()==21);for(int p:s.first)assert(find(s.second.begin(),s.second.end(),p)==s.second.end());U mask=0;for(int d=0;d<18;d++){int cnt[17]={};for(int p:s.second)cnt[proj(p,d)]++;for(int p:s.first)cnt[proj(p,d)]--;if(all_of(cnt,cnt+17,[](int n){return n==1;}))mask|=1u<<d;}assert(mask==masks[i]);for(int e=1;e<index[i];e++)for(int d=0;d<18;d++)assert(moment(s,d,e)==0);bool nonzero=false;for(int d=0;d<18;d++)nonzero|=moment(s,d,index[i])!=0;assert(nonzero);int c=cid[i];set<int> amps,sep;for(auto &g:cs[c].stab){auto r=trans(s,g);int a=moment(r,3,8);amps.insert(a);amps.insert(m(-a));int v=diff(r.first[1],r.first[0]);sep.insert(v/17?m((v%17)*inv(v/17)):17);}if(i==1){assert((amps==set<int>{2,15}));assert((sep==set<int>{9,16}));int center=scale(sumpts(s.first),inv(4));for(int& p:s.first)p=diff(p,center);for(int& p:s.second)p=diff(p,center);for(int p:s.second)assert(find(s.second.begin(),s.second.end(),scale(p,16))!=s.second.end());for(int p:s.first)assert(find(s.first.begin(),s.first.end(),scale(p,16))!=s.first.end());set<int> x;for(int p:s.first)x.insert(p/17);assert((x==set<int>{6,8,9,11}));nonzero=false;for(int d=0;d<18;d++)nonzero|=moment(s,d,10)!=0;assert(nonzero);}if(i==3)assert((amps==set<int>{1,4,13,16}));if(i==0||i==2){assert(sep.size()<=2);int center=scale(sumpts(s.first),inv(4));set<int> x;for(int p:s.first)x.insert(diff(p,center)/17);assert((x==set<int>{3,9,10,12}));int s2=0,s3=0;for(int a:x){s2=m(s2+pw(a,2));s3=m(s3+pw(a,3));}assert(s2==11&&s3==16);}}
 cout<<"Four signed shapes: masks/indices, amplitudes, negative ratios and symmetry PASS\n";
}
void check_time(){int n=0,all4=0;for(U z=0;z<(1u<<17);z++)if(__builtin_popcount(z)==8){int r[17];for(int t=0;t<17;t++){r[t]=1;for(int i=0;i<17;i++)if(z&(1u<<i))r[t]=m(r[t]*(t-i));}for(int a=1;a<17;a++){n++;bool ok=true;for(int t=0;t<17;t++)if(r[t]){int v=m(a*r[t]);ok&=v==1||v==4||v==13||v==16;}all4+=ok;}}assert(n==388960&&all4==0);cout<<"No eight-root time polynomial with all nine nonzero values in +/-1,+/-4: "<<n<<" checks\n";}
int main(int argc,char**argv){for(int i=1;i<17;i++)invs[i]=pw(i,15);for(int i=0;i<289;i++)for(int j=0;j<289;j++)difft[i][j]=diff(i,j);for(int i=0;i<17;i++)for(int j=0;j<289;j++)scalet[i][j]=scale(j,i);for(int n=0;n<18;n++)for(int k=0;k<6;k++){int a=1;for(int j=0;j<k;j++)a=a*(n-j)/(j+1);binom[n][k]=(k<=n?a:0);}auto cs=cases();if(argc>1&&string(argv[1])=="--shapes"){check_shapes(cs);check_time();return 0;}if(argc==1||string(argv[1])=="--cases"){for(int i=0;i<(int)cs.size();i++){cout<<i<<" dirs";for(int s:cs[i].dirs)cout<<" "<<s;cout<<" stab="<<cs[i].stab.size()<<endl;}return 0;}int ci=atoi(argv[1]);assert(ci>=0&&ci<(int)cs.size());auto &c=cs[ci];auto ns=negative_cases(c);auto mass=orbit_mass(c,ns);cout<<"ORBIT MASS "<<ci<<" "<<mass<<endl;if(argc>2&&string(argv[2])=="--mass")return 0;size_t lo=argc>2?atoi(argv[2]):0,hi=argc>3?min((size_t)atoi(argv[3]),ns.size()):ns.size();cout<<"CASE "<<ci<<" dirs";for(int s:c.dirs)cout<<" "<<s;cout<<" stab="<<c.stab.size()<<" negcases="<<ns.size()<<" range "<<lo<<" "<<hi<<endl;uint64_t nodes=0,sols=0;for(size_t i=lo;i<hi;i++){Search s(c.dirs,ns[i],ci);s.run();nodes+=s.nodes;sols+=s.sols;if((i+1)%10000==0)cout<<"PROGRESS "<<ci<<" "<<i+1<<" nodes "<<nodes<<" sols "<<sols<<endl;}cout<<"TOTAL "<<ci<<" "<<lo<<" "<<hi<<" cases "<<hi-lo<<" nodes "<<nodes<<" sols "<<sols<<endl;}
