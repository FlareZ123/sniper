// Agent 46: exact classical prefix mass for the Ferrers age quotient.
// Hidden-run moments, visible record polynomials, and a drop-oldest odd dot.
#define main saturated_base_main
#include "parking_two_step_saturated_agent46.cpp"
#undef main

using U=uint64_t;
U ipow(U x,int e){U z=1;while(e--)z*=x;return z;}
int leading(unsigned m){return __builtin_ctz(~m);}
// All numbers in moments/masses are bounded by 20^12 (<2^64).
// Restrict this implementation to the intended finite-size computation.
struct Moments{
 vector<map<U,U>> cache;
 vector<vector<U>> tab[2];
 Moments():cache(G+1){assert(n<=20&&t<=11&&G<=12&&t+1<=n);for(int odd=0;odd<=1;odd++){int p=t+odd;auto &table=tab[odd];table.resize(1u<<p);
  for(unsigned S=0;S<(1u<<p);S++){if(!feasible(p,S))continue;int b=pc(S),u=p-b;int before[J],j=0,k=0;for(int i=0;i<p;i++)if(S>>i&1)before[j++]=k;else k++;assert(j==b&&k==u);
   table[S].resize(1u<<b);for(unsigned A=0;A<(1u<<b);A++){U key=0;for(unsigned x=A;x;x&=x-1)key+=U(1)<<(4*before[__builtin_ctz(x)]);table[S][A]=moment(u,key);}
  }
 }}
 U moment(int u,U key){if(key&15)return 0;auto &m=cache[u];auto it=m.find(key);if(it!=m.end())return it->second;
  vector<U> dp(1u<<G),next(dp.size());dp[0]=1;unsigned all=(1u<<G)-1;
  for(int k=1;k<=u;k++){fill(next.begin(),next.end(),0);for(unsigned occ=0;occ<dp.size();occ++)if(dp[occ]){unsigned free=all^occ;for(unsigned x=free;x;x&=x-1){int y=__builtin_ctz(x);unsigned higher=free&~((1u<<(y+1))-1);int z=higher?__builtin_ctz(higher):G;next[occ|(1u<<y)]+=dp[occ]*(z-y);}}
   int e=(key>>(4*k))&15;if(e)for(unsigned occ=0;occ<next.size();occ++)if(next[occ])next[occ]*=ipow(leading(occ),e);dp.swap(next);
  }U total=0;for(U x:dp)total+=x;m[key]=total;return total;
 }
};
struct Poly{
 vector<U> c;vector<unsigned> used;
 explicit Poly(int b):c(1u<<b){}
 void add(unsigned a,U z){if(!c[a])used.push_back(a);c[a]+=z;}
 void reset(){for(unsigned a:used)c[a]=0;used.clear();}
 U eval(const U*mu)const{U s=0;for(unsigned a:used)s+=c[a]*mu[a];return s;}
};
// Multiply by each (visible gap + hidden leading run) at a rightmost-hole event.
inline void expand(Poly&p,const int*rank,const int*gap,int k,unsigned a,U z){if(!k){p.add(a,z);return;}--k;expand(p,rank,gap,k,a,z*gap[k]);expand(p,rank,gap,k,a|(1u<<rank[k]),z);}
inline void orderpoly(Poly&p,const int*age,unsigned m){U z=1;int ranks[J],gaps[J],k=0;
 for(unsigned x=m;x;x&=x-1){int y=__builtin_ctz(x),j=y+1;while(j<L&&age[j]>=0&&age[j]<age[y])j++;int d=j-y;if(j==L){ranks[k]=age[y];gaps[k++]=d;}else z*=d;}
 expand(p,ranks,gaps,k,0,z);
}
struct Dot{W even=0,odd=0;U mass0=0,mass1=0;};
Dot exact_mass(const Layers<V>&v,const Moments&M){Dot all;
 #pragma omp parallel
 {Dot local;
 // A mask is processed independently; pattern polynomials are shared across every chronology S.
 #pragma omp for schedule(dynamic,1)
 for(int mm=0;mm<(1<<L);mm++){unsigned m=mm;int b=pc(m),u=t-b;if(b>t||u>G)continue;const Row&r=rows[b][mrank[m]];const auto&pat=patterns(b,r.k);
  int sites[J],q=0;for(unsigned x=m;x;x&=x-1)sites[q++]=__builtin_ctz(x);assert(q==b);
  vector<const V*>values;vector<const U*>even,oldH,oldV;
  for(unsigned S=0;S<(1u<<t);S++)if(pc(S)==b){values.push_back(v[S].data()+r.off);even.push_back(M.tab[0][S].data());oldH.push_back(u<G?M.tab[1][S<<1].data():nullptr);oldV.push_back(b<L?M.tab[1][(S<<1)|1].data():nullptr);}
  Poly p0(b),p1(b+1);int age[J],apos[J],anon[J];
  for(size_t a=0;a<pat.size();a++){fill(age,age+L,-1);int c=0;for(int j=0;j<b;j++){int d=(pat[a]>>(4*j))&15;age[sites[j]]=d;if(j>=r.k&&d>=min(b,O)){apos[c]=sites[j];anon[c++]=d;}}
   sort(anon,anon+c);
   do {for(int j=0;j<c;j++)age[apos[j]]=anon[j];orderpoly(p0,age,m);
    if(b<L){for(int j=0;j<b;j++)age[sites[j]]++;for(unsigned x=((1u<<L)-1)^m;x;x&=x-1){int y=__builtin_ctz(x);age[y]=0;orderpoly(p1,age,m|(1u<<y));age[y]=-1;}for(int j=0;j<b;j++)age[sites[j]]--;}
   }while(next_permutation(anon,anon+c));
   for(size_t j=0;j<values.size();j++){U w0=p0.eval(even[j]),w1=(oldH[j]?p0.eval(oldH[j]):0)+(oldV[j]?p1.eval(oldV[j]):0);I score=decode(values[j][a]);local.even+=W(w0)*score;local.odd+=W(w1)*score;local.mass0+=w0;local.mass1+=w1;}
   p0.reset();p1.reset();
  }
 }
 #pragma omp critical
 {all.even+=local.even;all.odd+=local.odd;all.mass0+=local.mass0;all.mass1+=local.mass1;}}
 assert(all.mass0==U(n-t+1)*ipow(n+1,t-1));assert(all.mass1==U(n-t)*ipow(n+1,t));return all;
}
#ifdef ORACLE
void mass_oracle(const Moments&M){assert(n<=9&&t<=5);mt19937 rng(461219);for(int rep=0;rep<4;rep++){
 auto v=alloc<V>(t,0);for(auto&z:v)for(V&x:z)x=encode(sgn*(rep?int(1+rng()%CAP):CAP));auto got=exact_mass(v,M);Dot want;vector<int>q;
 function<void(unsigned,U)>walk=[&](unsigned occ,U w){int p=q.size();if(p==t||p==t+1){vector<int>r(q.begin()+(p==t+1),q.end());auto P=project(r);W val=W(w)*decode(v[P.S][P.idx]);if(p==t){want.even+=val;want.mass0+=w;}else{want.odd+=val;want.mass1+=w;return;}}
 unsigned free=((1u<<n)-1)^occ;for(unsigned x=free;x;x&=x-1){int y=__builtin_ctz(x);unsigned higher=free&~((1u<<(y+1))-1);int z=higher?__builtin_ctz(higher):n;q.push_back(y);walk(occ|(1u<<y),w*(z-y));q.pop_back();}};walk(0,1);
 assert(got.even==want.even&&got.odd==want.odd&&got.mass0==want.mass0&&got.mass1==want.mass1);assert(pair_prefix(v,false)<=got.even&&pair_prefix(v,true)<=got.odd);printf("MASS ORACLE PASS rep=%d even=%s odd=%s mass0=%llu mass1=%llu\n",rep,dec(got.even).c_str(),dec(got.odd).c_str(),(unsigned long long)got.mass0,(unsigned long long)got.mass1);
 }}
#endif
int main(int argc,char**argv){assert(argc==8||argc==10);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);K=atoi(argv[4]);O=atoi(argv[5]);sgn=atoi(argv[6]);H=atoi(argv[7]);B=argc==10?atoi(argv[8]):0;QLOW=argc==10?atoi(argv[9]):0;G=n-L;assert(t>=2&&t<=11&&n<=20&&L>=1&&L<=18&&G>=1&&G<=12&&n>t&&0<=K&&K<=t&&0<=O&&O<=t&&0<=QLOW&&QLOW<=min(B,K+1)&&B<=L&&abs(sgn)==1&&H>=0);prepare();Moments M;printf("n=%d t=%d L=%d K=%d old=%d B=%d QLOW=%d sign=%d cap=%d full=%zu frozen=%zu count=2\n",n,t,L,K,O,B,QLOW,sgn,CAP,size_of(t),size_of(t-2));fflush(stdout);
#ifdef ORACLE
 mass_oracle(M);return 0;
#endif
 auto v=alloc<V>(t,encode(sgn*CAP));int prevdiv=0;for(int h=0;h<=H;h++){int mn=CAP+1,mx=-CAP-1;
 #pragma omp parallel for reduction(min:mn) reduction(max:mx) schedule(dynamic,1)
 for(int S=0;S<(1<<t);S++)for(V z:v[S]){int x=decode(z);mn=min(mn,x);mx=max(mx,x);}assert(sgn*mn>0&&sgn*mx>0);
 W even=0,odd=0;bool anchor=h>=6&&(h<=10||h%6==0||h==H);Rate rate;if(h==0||anchor)rate=stream_step<true>(v);if(anchor){Dot z=exact_mass(v,M);even=z.even;odd=z.odd;assert(sgn*even>0&&sgn*odd>0);}int d=max(I(1),(I(n)*n*max(abs(mn),abs(mx))+CAP-1)/CAP);setdiv(d);printf("h %d div %d min %d max %d even %s odd %s rate %lld/%lld approx %.12f\n",h,prevdiv,mn,mx,dec(even).c_str(),dec(odd).c_str(),(long long)rate.a,(long long)rate.b,double(rate.a)/rate.b);fflush(stdout);if(h==H)break;stream_step<false>(v);prevdiv=d;}
}
