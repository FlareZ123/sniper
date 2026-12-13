#define main censusD5_main
#include "censusD5_58.cpp"
#undef main
// A k=2 code has a unique unordered pair of rank-two words. Their sum
// is invertible: both kernels and both images are complementary.
struct Coset {uint16_t r,l;uint8_t sing;bool ok;};
uint32_t H2[8][16];
uint64_t anchors=0,rawAnchors=0,validCosets=0,pairs=0,thirds=0,rawB=0,rejected=0,emitted=0;
unordered_set<uint64_t> seenA;
int shard=0,nsh=1,limit=INT_MAX; bool insideD=false;
void extend(M a,M b){
 auto keyA=key(Key<2>{a,b});auto ha=hashkey(keyA);if(seenA.count(ha))return;
 vector<G> stab;for(G g:aut){auto y=key(Key<2>{g(a),g(b)});seenA.insert(hashkey(y));if(y==keyA)stab.push_back(g);}assert(!stab.empty());
 int id=anchors++;if(id>=limit||id%nsh!=shard)return;
 assert(rk[a]==2&&rk[b]==2&&rk[a^b]==4&&!(km[a]&km[b])&&!(lm[a]&lm[b]));
 int rm=km[a]|km[b],lm0=lm[a]|lm[b];Space W;W.add(a);W.add(b);vector<M>comp;for(M x:(insideD?Dbasis:Sbasis))if(W.add(x))comp.push_back(x);assert(comp.size()==(insideD?Dbasis.size():Sbasis.size())-2);auto reps=span(comp);M w[4]={0,a,b,M(a^b)};
 Coset info[2048]{};vector<int> valid;
 for(int t=1;t<(int)reps.size();t++){
  int r=rm,l=lm0,sing=0;bool ok=true;
  for(int i=0;i<4;i++){M m=reps[t]^w[i];if(rk[m]<3||forbidden[m]||(r&km[m])||(l&lm[m])){ok=false;break;}r|=km[m];l|=lm[m];if(rk[m]<4)sing|=1<<i;}
  if(ok){info[t]={uint16_t(r^rm),uint16_t(l^lm0),uint8_t(sing),true};valid.push_back(t);validCosets++;}
 }
 for(int x:valid)for(int y:valid){if(y<=x)continue;int z=x^y;if(z<=y)continue;
  auto p=info[x],q=info[y],s=info[z];if(!s.ok||(p.r&q.r)||(p.r&s.r)||(q.r&s.r)||(p.l&q.l)||(p.l&s.l)||(q.l&s.l))continue;
  pairs++;int rr=p.r|q.r|s.r,ll=p.l|q.l|s.l;uint32_t h=H2[0][6]&H2[1][p.sing]&H2[2][q.sing]&H2[3][s.sing];
  for(int t:valid){if(t<=z||t>(t^x)||t>(t^y)||t>(t^z))continue;thirds++;int r=rr,l=ll;uint32_t hh=h;bool good=true;int ids[4]={t,t^x,t^y,t^z};for(int i=0;i<4;i++){auto u=info[ids[i]];if(!u.ok||(r&u.r)||(l&u.l)){good=false;break;}r|=u.r;l|=u.l;hh&=H2[i+4][u.sing];}if(!good)continue;assert((r|rm)==65534&&(l|lm0)==65534);if(hh){rejected++;continue;}
   rawB++;Key<5> f{a,b,reps[x],reps[y],reps[t]};auto canon=key(f);bool keep=true;for(G g:stab){Key<5>y;for(int i=0;i<5;i++)y[i]=g(f[i]);if(key(y)<canon){keep=false;break;}}if(!keep)continue;emitted++;cout<<2;for(M m:canon)cout<<" "<<m;cout<<"\n";
  }
 }
}
int main(int argc,char**argv){ios::sync_with_stdio(false);cin.tie(nullptr);A=atoi(argv[1]);C=atoi(argv[2]);if(argc>3)shard=atoi(argv[3]);if(argc>4)nsh=atoi(argv[4]);if(argc>5)limit=atoi(argv[5]);if(argc>6)insideD=atoi(argv[6]);assert(shard>=0&&shard<nsh);init();
 uint32_t ok[32]{};for(int i=0;i<32;i++)for(int h=1;h<32;h++)if(__builtin_parity(h&i))ok[i]|=1u<<h;for(int j=0;j<8;j++)for(int s=0;s<16;s++){uint32_t a=~1u;for(int i=0;i<4;i++)if(s>>i&1)a&=ok[4*j+i];H2[j][s]=a;}
 vector<M> v;for(M m:span(insideD?Dbasis:Sbasis))if(rk[m]==2&&!forbidden[m])v.push_back(m);if(!insideD)assert(v.size()==875);sort(v.begin(),v.end());for(M a:v)for(M b:v)if(a<b&&!(km[a]&km[b])&&!(lm[a]&lm[b])){rawAnchors++;extend(a,b);}
 cerr<<"FINAL R "<<A<<" "<<C<<" D "<<Dbasis.size()<<" aut "<<aut.size()<<" insideD "<<insideD<<" anchors "<<anchors<<" rawanchors "<<rawAnchors<<" seen "<<seenA.size()<<" validcosets "<<validCosets<<" pairs "<<pairs<<" thirds "<<thirds<<" rawB "<<rawB<<" rejected "<<rejected<<" emit "<<emitted<<"\n";
}
