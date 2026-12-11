#define main generate_main
#include "check_k5_canon_agent93.cpp"
#undef main
#include <map>
#include <string>
constexpr U ALL10=1023;
constexpr V ALL45=(1ull<<45)-1, BAD=(1ull<<63);
V pm[1024],incident[1024];
int ix[10][10],col[1024],piv[75];
using R=array<int64_t,84>;
struct M{V mask; U used; R row;array<int8_t,75>c;};vector<M> ms;
long long tested=0,rows=0,maxcoef=0;
void init(){int k=0;for(int a=0;a<10;a++)for(int b=a+1;b<10;b++)ix[a][b]=ix[b][a]=k++;for(U s=0;s<1024;s++){for(int i=0;i<10;i++)for(int j=i+1;j<10;j++)if((s>>i&1)&&(s>>j&1))pm[s]|=1ull<<ix[i][j];incident[s]=ALL45^pm[ALL10^s];}k=0;for(U s=0;s<512;s++)if(pc(s)==3)col[s]=k++;assert(k==84);
 for(int a=0;a<10;a++)for(int b=a+1;b<10;b++)for(int c=a+1;c<10;c++)for(int d=c+1;d<10;d++)for(int e=c+1;e<10;e++)for(int f=e+1;f<10;f++){U t=(1<<a)|(1<<b)|(1<<c)|(1<<d)|(1<<e)|(1<<f);if(pc(t)!=6)continue;M m{};m.mask=(1ull<<ix[a][b])|(1ull<<ix[c][d])|(1ull<<ix[e][f]);m.used=t;int q[3][2]={{a,b},{c,d},{e,f}};for(int s=0;s<8;s++){U mask=0;for(int i=0;i<3;i++)mask|=1u<<q[i][s>>i&1];if(!(mask&512))m.row[col[mask]]=pc(s)&1?-1:1;}ms.push_back(m);}assert(ms.size()==3150);
 array<R,84> b{};int rank=0;for(auto&m:ms){R x=m.row;for(int i=0;i<84;i++)if(x[i]){if(!b[i][i]){if(x[i]<0)for(int j=i;j<84;j++)x[j]=-x[j];assert(x[i]==1);b[i]=x;rank++;break;}auto q=x[i];for(int j=i;j<84;j++){__int128 z=(__int128)x[j]-(__int128)q*b[i][j];assert(z>-(1ll<<60)&&z<(1ll<<60));x[j]=z;}}}assert(rank==75);k=0;for(int i=0;i<84;i++)if(b[i][i])piv[k++]=i;for(auto&m:ms)for(int j=0;j<75;j++)m.c[j]=m.row[piv[j]];
}
// Returns all pairs belonging to a 4-cut of H; BAD if H is not 4-connected.
V parent(const Adj&a){V cover=0;for(int i=0;i<10;i++){if(pc(a[i])==5)cover|=pm[ALL10^(a[i]|(1u<<i))];for(int j=i+1;j<10;j++){U s=a[i]&a[j];int d=pc(s);if(d>=5)return BAD;if(d==4)cover|=pm[ALL10^(s|(1u<<i)|(1u<<j))];if(d>=3)for(int k=j+1;k<10;k++){U t=s&a[k];int c=pc(t);if(c>=4)return BAD;if(c==3)cover|=pm[ALL10^(t|(1u<<i)|(1u<<j)|(1u<<k))];}}}return cover;}
// Exact 5-connectivity for cap-5 complements on 11 vertices.
bool conn(const Adj&a){array<int,2048> cnt{};for(int i=0;i<11;i++){U s=a[i];if(pc(s)>5)return false;if(pc(s)==5&&++cnt[s]==2)return false;for(U t=s;t;t=(t-1)&s)if(pc(t)==4&&++cnt[t]==3)return false;}return true;}
bool minimal(const Adj&h,U D){Adj a=h;a[10]=D;U slack=0;for(int i=0;i<10;i++){if(D>>i&1)a[i]|=1u<<10;if(pc(a[i])<5)slack|=1u<<i;}for(U s=slack;s;s&=s-1){int i=low(s);for(U t=(s&(s-1))&~a[i];t;t&=t-1){int j=low(t);a[i]|=1u<<j;a[j]|=1u<<i;bool ok=conn(a);a[i]^=1u<<j;a[j]^=1u<<i;if(ok)return false;}}return true;}
bool full(const vector<const M*>& avail,U A,U B){array<array<int64_t,75>,75> b{};int r=0,units=0;tested++;for(auto mp:avail){auto&m=*mp;U rest=ALL10^m.used;if(!(A&rest)||!(B&rest)||pc((A|B)&rest)<2)continue;rows++;array<int64_t,75>x{};for(int i=0;i<75;i++)x[i]=m.c[i];for(int i=0;i<75;i++)if(x[i]){if(!b[i][i]){if(x[i]<0)for(int j=i;j<75;j++)x[j]=-x[j];b[i]=x;r++;units+=x[i]==1;break;}auto&p=b[i];while(x[i]){auto q=x[i]/p[i];for(int j=i;j<75;j++){__int128 z=(__int128)x[j]-(__int128)q*p[j];if(z<=-((__int128)1<<60)||z>=((__int128)1<<60)){cerr<<"overflow\n";exit(4);}x[j]=z;maxcoef=max(maxcoef,(long long)llabs(x[j]));}if(x[i]){units-=p[i]==1;if(x[i]<0)for(int j=i;j<75;j++)x[j]=-x[j];swap(x,p);units+=p[i]==1;}}}if(r==75&&units==75)return true;}cerr<<"FAIL rank "<<r<<" units "<<units<<endl;return false;}
// Sufficient double-reserve criterion: four a's each having at least four safe b's.
bool doubleReserve(V bad,U A,U B){int good=0;for(U s=A;s;s&=s-1){int a=low(s),k=0;for(U t=B&~(1u<<a);t;t&=t-1){int b=low(t);if(!(bad>>ix[a][b]&1))k++;}if(k>=4)good++;}if(good>=4)return true;good=0;for(U s=B;s;s&=s-1){int a=low(s),k=0;for(U t=A&~(1u<<a);t;t&=t-1){int b=low(t);if(!(bad>>ix[a][b]&1))k++;}if(k>=4)good++;}return good>=4;}
// Canonical graph code with ordered color classes A\B,A intersection B,B\A,other.
V colorcode(const Adj&h,U A,U B){n=10;Part p;U c[4]={U(A&~B),U(A&B),U(B&~A),U(ALL10^(A|B))};V sz=0;for(U s:c){sz=(sz<<4)|pc(s);if(s)p.push_back(s);}return (sz<<45)|canon_rec(h,p);}
int main(int argc,char**argv){init();ifstream in("maxdeg5_n10.bin",ios::binary);if(!in)return 1;long long start=argc>1?stoll(argv[1]):0,end=argc>2?stoll(argv[2]):1249973;bool countOnly=argc>3;in.seekg(start*8);long long parents=0,conn4=0,cut4=0,roots=0,contract=0,minroots=0,pairs=0,reserve=0,duplicates=0,bad=0;unordered_set<V> seen;
 // root subset zeta transform, on the compressed allowed vertex set
 for(V x;parents<end-start&&in.read((char*)&x,8);){parents++;Adj h=decode(x,10);V base=parent(h);if(base&BAD)continue;conn4++;if(!base)continue;cut4++;
  U free=0;for(int i=0;i<10;i++)if(pc(h[i])<5)free|=1u<<i;
  U expand[1024],common[1024];V cv[1024];int ell=pc(free),lim=1<<ell;int vv[10],j=0;for(U t=free;t;t&=t-1)vv[j++]=low(t);expand[0]=0;common[0]=ALL10;cv[0]=0;
  for(int s=1;s<lim;s++){int i=__builtin_ctz((unsigned)s),t=s&(s-1);expand[s]=expand[t]|(1u<<vv[i]);common[s]=common[t]&h[vv[i]];int size=pc(s)+pc(common[s]);cv[s]=size>=6?BAD:size==5?pm[ALL10^(expand[s]|common[s])]:0;}
  for(int i=0;i<ell;i++)for(int s=0;s<lim;s++)if(s>>i&1)cv[s]|=cv[s^(1<<i)];
  vector<const M*> avail;bool availReady=false;
  for(int s=0;s<lim;s++){if(pc(s)>5||(cv[s]&BAD))continue;roots++;U D=expand[s],C=ALL10^D;V ctr=(ALL45^x)&~(base|cv[s]);if(ctr&incident[D])continue;int cc=__builtin_popcountll(ctr),d=pc(C);if(cc>(d<=8?12:6))continue;contract++;
   if(!minimal(h,D))continue;minroots++;
   auto test=[&](U A,U B){V forbid=(pc(A)==4?pm[A]:0)|(pc(B)==4?pm[B]:0);if(ctr&~forbid)return;pairs++;if(doubleReserve(base,A,B)){reserve++;return;}V key=min(colorcode(h,A,B),colorcode(h,B,A));if(!seen.insert(key).second){duplicates++;return;}if(countOnly)return;if(!availReady){for(auto&m:ms)if(!(m.mask&x))avail.push_back(&m);availReady=true;}if(!full(avail,A,B)){cerr<<"BAD graph "<<x<<" A "<<A<<" B "<<B<<" D "<<D<<endl;bad++;exit(2);}};
   // Shrinking one side in the overlap until both size 4 or disjoint suffices.
   for(U A=C;A;A=(A-1)&C)if(pc(A)==4){U F=C^A;if(d<=8){int need=8-d;for(U I=A;;I=(I-1)&A){if(pc(I)==need){U B=F|I;if(A<B)test(A,B);}if(!I)break;}}else test(A,F);}
   if(d==10&&!ctr)for(U A=C;A;A=(A-1)&C)if(pc(A)==5&&A<(C^A))test(A,C^A);
  }
  if(parents%100000==0)cerr<<"at "<<start+parents<<" minroots="<<minroots<<" pairs="<<pairs<<" unique="<<seen.size()<<" tested="<<tested<<endl;
 }
 cout<<"range="<<start<<":"<<end<<" parents="<<parents<<" conn4="<<conn4<<" cut4="<<cut4<<" roots="<<roots<<" contractFilter="<<contract<<" minroots="<<minroots<<" pairs="<<pairs<<" doubleReserve="<<reserve<<" duplicates="<<duplicates<<" unique="<<seen.size()<<" tested="<<tested<<" rows="<<rows<<" maxcoef="<<maxcoef<<" bad="<<bad<<endl;
}
