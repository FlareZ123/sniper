// A2: nine distinct extras, same deficit-four sign/root conditions.
// First seven sorted extras, exact projective two-label table in GF(512).
#define main repeated_deficit4_main
#include "central39_c73_deficit4_repeated_agent2.cpp"
#undef main
struct PairTable{
 vector<uint32_t> div,off;vector<int32_t> maxfirst;vector<uint16_t> flat;array<vector<uint16_t>,512> noC;
 int mul(int a,int b)const{return a&&b?gf.ex[gf.lg[a]+gf.lg[b]]:0;}
 PairTable():div(512*512),off(512*512+1),maxfirst(512*512,-1){
  for(int c=1;c<512;c++)for(int a=1;a<512;a++)div[(c<<9)|a]=gf.ex[mod(gf.lg[a]-gf.lg[c],G)];
  vector<vector<uint16_t>> tmp(512*512);
  for(int a=P-2;a>=0;a--)for(int b=P-1;b>a;b--){int za=gf.ex[7*a],zb=gf.ex[7*b],s=za^zb,p=mul(za,zb);uint16_t ab=(a<<7)|b;noC[s].push_back(ab);for(int bn=0;bn<512;bn++){int an=mul(bn,s)^p,key=(bn<<9)|an;tmp[key].push_back(ab);maxfirst[key]=max(maxfirst[key],a);}}
  for(int k=0;k<512*512;k++){off[k]=flat.size();flat.insert(flat.end(),tmp[k].begin(),tmp[k].end());}off.back()=flat.size();assert(flat.size()==choose(P,2)*512);
 }
}pt;
struct DistinctSearch{
 const Search&s;HalfList left,right;array<vector<uint32_t>,4> rr;vector<uint32_t> last;array<vector<U>,3> adj;vector<U> forceR;int cutoff;array<array<uint32_t,2*G>,4> pack{};
 DistinctSearch(const Search&ss):s(ss),left(s.list(3)),right(s.list(4)){
  for(int i=0;i<4;i++){int sh=mod(-7*s.d[i],G);for(int e=0;e<2*G;e++)pack[i][e]=uint32_t(gf.ex[e])|(uint32_t(gf.ex[e+sh])<<9)|(uint32_t(gf.ex[e+s.roots[0].shift[i]])<<18);}
  for(int i=0;i<4;i++){rr[i].resize(right.lab.size());for(int j=0;j<(int)right.lab.size();j++)rr[i][j]=right.logs[j][i];}last.resize(right.lab.size());for(int j=0;j<(int)right.lab.size();j++)last[j]=right.lab[j][3];
  cutoff=s.labels[s.labels.size()-3];array<U,P> force{};array<array<U,P>,3> flip{};
  for(int m=0;m<P;m++){vector<int>a;for(int x:s.labels)if(x>m)a.push_back(x);if(a.size()<2)continue;if(a.size()==2){force[m]=ALL;for(int j=0;j<3;j++)flip[j][m]=s.masks[j][a[0]]^s.masks[j][a[1]];}else{U f=0;for(int x:a)for(int j=0;j<3;j++)f|=s.masks[j][a[0]]^s.masks[j][x];force[m]=ALL^f;}}
  forceR.resize(last.size());for(int j=0;j<3;j++)adj[j].resize(last.size());for(int i=0;i<(int)last.size();i++){forceR[i]=force[last[i]];for(int j=0;j<3;j++)adj[j][i]=right.m[j][i]^flip[j][last[i]];}
  U coverage=0;for(int j=6;j<69;j++)coverage+=choose(j,6)*choose(68-j,2);assert(coverage==choose(69,9));
 }
 void pair(int li,int ri,int a,int b,Counts&c)const{if(!s.allowed[a]||!s.allowed[b])return;assert(a>(int)last[ri]&&b>a);c.root1++;U w=0;for(int j=0;j<3;j++)w|=left.m[j][li]^right.m[j][ri]^s.consts[j]^s.masks[j][a]^s.masks[j][b];if(w!=ALL)return;c.sign++;
  int z=0;for(int i=0;i<4;i++)z^=gf.ex[(s.roots[1].base[i]+left.logs[li][i+4]+right.logs[ri][i+4]+s.roots[1].f[a][i]+s.roots[1].f[b][i])%G];if(z)return;c.root2++;
  E e;for(int i=0;i<3;i++)e[i]=left.lab[li][i];for(int i=0;i<4;i++)e[i+3]=right.lab[ri][i];e[7]=a;e[8]=b;assert(is_sorted(e.begin(),e.end())&&s.rootpass(e,0)&&s.rootpass(e,1));for(int k=2;k<8;k++)if(!s.rootpass(e,k))return;c.allroots++;if(exact(s.d,e)){c.exact++;
   #pragma omp critical
   {cerr<<"UNIFORM D";for(int x:s.d)cerr<<' '<<x;cerr<<" E";for(int x:e)cerr<<' '<<x;cerr<<'\n';}
  }}
 void candidate(int li,int ri,uint32_t abc,int key,Counts&c)const{int C=abc>>18,A=abc&511,B=(abc>>9)&511,m=last[ri];if(C){assert(key>=0&&key<512*512);for(unsigned j=pt.off[key];j<pt.off[key+1];j++){int a=pt.flat[j]>>7,b=pt.flat[j]&127;if(a<=m)break;pair(li,ri,a,b,c);}}
  else if(B){int q=pt.div[(B<<9)|A];for(uint16_t ab:pt.noC[q]){int a=ab>>7,b=ab&127;if(a<=m)break;pair(li,ri,a,b,c);}}
  else if(!A){for(int a:s.labels)if(a>m)for(int b:s.labels)if(b>a)pair(li,ri,a,b,c);}
 }
 Counts run()const{Counts out;
 #pragma omp parallel
 {Counts c;
  #pragma omp for schedule(dynamic,8)
  for(int li=0;li<(int)left.lab.size();li++){int r=right.start[left.lab[li][2]+1],n=right.lab.size();int o[4];for(int i=0;i<4;i++)o[i]=(s.roots[0].base[i]+left.logs[li][i])%G;
#ifdef __AVX512F__
   __m512i oo[4];for(int i=0;i<4;i++)oo[i]=_mm512_set1_epi32(o[i]);const auto mask9=_mm512_set1_epi32(511),zero=_mm512_setzero_si512(),cut=_mm512_set1_epi32(cutoff);__m512i lm[3];for(int j=0;j<3;j++)lm[j]=_mm512_set1_epi64(left.m[j][li]^s.consts[j]);
   for(;r+16<=n;r+=16){auto lm32=_mm512_loadu_si512(last.data()+r);unsigned valid=_mm512_cmp_epi32_mask(lm32,cut,_MM_CMPINT_LE);if(!valid)continue;unsigned pre=0;for(int h=0;h<2;h++){if(!(valid&(255u<<(8*h))))continue;int off=r+8*h;auto w=_mm512_xor_si512(lm[0],_mm512_loadu_si512(adj[0].data()+off));for(int j=1;j<3;j++)w=_mm512_or_si512(w,_mm512_xor_si512(lm[j],_mm512_loadu_si512(adj[j].data()+off)));auto f=_mm512_loadu_si512(forceR.data()+off);pre|=unsigned(_mm512_cmpeq_epi64_mask(_mm512_and_si512(w,f),f))<<(8*h);}pre&=valid;if(!pre)continue;__m512i z=zero;for(int i=0;i<4;i++){auto ix=_mm512_add_epi32(_mm512_loadu_si512(rr[i].data()+r),oo[i]);z=_mm512_xor_si512(z,_mm512_mask_i32gather_epi32(zero,pre,ix,pack[i].data(),4));}auto C=_mm512_srli_epi32(z,18),A=_mm512_and_si512(z,mask9),B=_mm512_and_si512(_mm512_srli_epi32(z,9),mask9),C9=_mm512_slli_epi32(C,9);auto an=_mm512_i32gather_epi32(_mm512_or_si512(C9,A),pt.div.data(),4),bn=_mm512_i32gather_epi32(_mm512_or_si512(C9,B),pt.div.data(),4),key=_mm512_or_si512(an,_mm512_slli_epi32(bn,9));auto mx=_mm512_i32gather_epi32(key,pt.maxfirst.data(),4);unsigned ok=pre&(_mm512_cmpgt_epi32_mask(mx,lm32)|_mm512_cmpeq_epi32_mask(C,zero));if(ok){alignas(64)uint32_t zz[16],kk[16];_mm512_store_si512(zz,z);_mm512_store_si512(kk,key);for(;ok;ok&=ok-1){int j=__builtin_ctz(ok);candidate(li,r+j,zz[j],kk[j],c);}}}
#endif
   for(;r<n;r++){if((int)last[r]>cutoff)continue;U w=0;for(int j=0;j<3;j++)w|=left.m[j][li]^s.consts[j]^adj[j][r];if((w&forceR[r])!=forceR[r])continue;uint32_t z=0;for(int i=0;i<4;i++)z^=pack[i][o[i]+rr[i][r]];int C=z>>18,A=z&511,B=(z>>9)&511,key=C?pt.div[(C<<9)|A]|(pt.div[(C<<9)|B]<<9):0;if(!C||pt.maxfirst[key]>(int)last[r])candidate(li,r,z,key,c);}
  }
  #pragma omp critical
  {out.add(c);}
 }return out;}
};
int main(int argc,char**argv){auto ds=shapes();int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):ds.size();assert(0<=lo&&lo<=hi&&hi<=(int)ds.size());for(int i=lo;i<hi;i++){auto t0=chrono::steady_clock::now();Search s(ds[i]);DistinctSearch d(s);auto c=d.run();double sec=chrono::duration<double>(chrono::steady_clock::now()-t0).count();cout<<i;for(int x:ds[i])cout<<' '<<x;cout<<" root1_forced "<<c.root1<<" sign "<<c.sign<<" root2 "<<c.root2<<" all "<<c.allroots<<" exact "<<c.exact<<" sec "<<sec<<endl;}}
