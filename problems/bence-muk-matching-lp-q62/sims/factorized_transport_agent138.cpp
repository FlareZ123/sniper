// Factorized quotient loads: unsigned modular subset transforms, exact common-scale
// coverage, upward rounding to a 64-bit capacitated flow. Numerical weight choice
// is discovery only; every reported upper bound uses integer verification.
#define main old_tuple_main
#include "tuple_transport_agent138.cpp"
#undef main
#include <omp.h>
using U=uint64_t; using W=__uint128_t;
constexpr W SCALE=W(1)<<72;
constexpr L FS=L(1)<<30;
constexpr U UNIT=65536;
string dec(W x){if(!x)return "0";string s;while(x){s+=char('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
// All operations are modulo the unsigned word size. Only fixed-rank output
// coefficients are used, with independently bounded true nonnegative values.
template<class T> void zeta(vector<T>&v,bool inv){
 size_t N=v.size();
 for(size_t h=1;h<N;h*=2){
 #pragma omp parallel for schedule(static) if(N>=1048576)
 for(size_t i=0;i<N/2;i++){
   size_t b=i&(h-1), a=(i-b)*2+b;
   if(inv)v[a+h]-=v[a];else v[a+h]+=v[a];
 }
 }
}
struct Edge64{int v,next; L c;};
struct Flow64{
 int S,T;vector<Edge64>a;vector<int>head,level,Q;
 Flow64(int N,int s,int t):S(s),T(t),head(N,-1),level(N),Q(N){}
 int add(int u,int v,L c){int k=a.size();a.push_back({v,head[u],c});head[u]=k;a.push_back({u,head[v],0});head[v]=k+1;return k;}
 bool bfs(){fill(level.begin(),level.end(),-1);int l=0,h=1;Q[0]=S;level[S]=0;while(l<h){int u=Q[l++];for(int k=head[u];k>=0;k=a[k].next)if(a[k].c&&level[a[k].v]<0){level[a[k].v]=level[u]+1;Q[h++]=a[k].v;}}return level[T]>=0;}
 L run(int ns,int ni,int gs){
 const int N=head.size();vector<L>ex(N);vector<int>h(N),cur(N),cnt(N+1),queue(N+1);vector<unsigned char>inq(N);int l=0,qend=0,limit=N-1;L work=0;
 for(int k=head[S];k>=0;k=a[k].next){assert(!(k&1));L z=a[k].c;if(z){a[k].c=0;a[k^1].c+=z;ex[a[k].v]+=z;}}
 auto enqueue=[&](int v){if(v==S||v==T||!ex[v]||h[v]>limit||inq[v])return;inq[v]=1;queue[qend]=v;qend=(qend+1)%(N+1);assert(qend!=l);};
 auto global=[&](){fill(h.begin(),h.end(),N);fill(cnt.begin(),cnt.end(),0);fill(inq.begin(),inq.end(),0);limit=N-1;l=qend=0;int bl=0,bh=1;Q[0]=T;h[T]=0;cnt[0]=1;while(bl<bh){int u=Q[bl++];for(int k=head[u];k>=0;k=a[k].next){int v=a[k].v;if(v==S||h[v]!=N||!a[k^1].c)continue;h[v]=h[u]+1;cnt[h[v]]++;Q[bh++]=v;}}cur=head;for(int v=0;v<N;v++)enqueue(v);work=0;};
 global();while(l!=qend){int u=queue[l];l=(l+1)%(N+1);inq[u]=0;if(h[u]>limit)continue;while(ex[u]&&h[u]<=limit){int &k=cur[u];for(;k>=0;k=a[k].next){work++;int v=a[k].v;if(a[k].c&&v!=S&&h[v]<=limit&&h[u]==h[v]+1)break;}
 if(k>=0){int v=a[k].v;L z=min(ex[u],a[k].c);a[k].c-=z;a[k^1].c+=z;ex[u]-=z;ex[v]+=z;enqueue(v);}
 else{int old=h[u],mn=N;for(int j=head[u];j>=0;j=a[j].next){work++;int v=a[j].v;if(a[j].c&&v!=S&&h[v]<=limit)mn=min(mn,h[v]);}int nh=mn==N?N:mn+1;assert(nh>old);cnt[old]--;h[u]=nh;cur[u]=head[u];if(nh<=limit)cnt[nh]++;if(old>0&&!cnt[old])limit=min(limit,old-1);}
 if(work>3LL*a.size()){global();break;}
 }}
 auto recover=[&](int u){for(int k=head[u];ex[u]&&k>=0;k=a[k].next)if((k&1)&&a[k].c){L z=min(ex[u],a[k].c);a[k].c-=z;a[k^1].c+=z;ex[u]-=z;ex[a[k].v]+=z;}assert(!ex[u]);};
 for(int i=ns;i<ns+ni;i++)recover(i);for(int i=ns-1;i>=0;i--)recover(i);for(int i=gs;i<S;i++)recover(i);assert(!bfs());return ex[T];
 }
};
struct Group{array<int,3> key;};
struct Item{int group;M comp;};
struct Domain{
 int ns,ni,gs,N,ell,K;M all;vector<int>id,single;vector<M>s,I;vector<Group>G;vector<Item>P;
 Domain(int rank){r=rank;n=3*r+1;full=(1u<<n)-1;ell=n-3;K=r-1;all=(1u<<ell)-1;
 for(int i=0;i<=n;i++){C[i][0]=1;for(int j=1;j<=min(i,r);j++)C[i][j]=(i?C[i-1][j-1]+C[i-1][j]:0);}
 id.assign(C[n][r],-1);single.assign(1u<<(n-2),-1);vector<M>pos;
 for(M m=(1u<<r)-1;m<=full;m=nxt(m)){if(__builtin_popcount(m&3)==1){id[idx(m)]=s.size();if(m&1)single[m>>2]=s.size();else assert(single[m>>2]+1==(int)s.size());s.push_back(m);}else if(!(m&3)&&allowed(m)){if(fibre(m))I.push_back(m);else pos.push_back(m);}}
 ns=s.size();ni=I.size();gs=ns+ni;for(int i=0;i<ni;i++)id[idx(I[i])]=ns+i;
 map<array<int,3>,int> gid;
 for(M e:pos){M f=early(e,false),g=early(e,true),l=pred(e);assert(f&&__builtin_popcount(f&3)==1&&valid(e,f));if(g&&(g&3)==3){int p=2;while(g>>p&1)p++;g=(g&~2u)|(1u<<p);}if(g&&__builtin_popcount(g&3)!=1)g=0;if(g)assert(valid(e,g));if(l)assert(fibre(l)&&allowed(l));array<int,3>key={id[idx(f)],g?id[idx(g)]:-1,l?id[idx(l)]:-1};assert(key[0]>=0&&(!g||key[1]>=0)&&(!l||key[2]>=ns));if(key[0]==key[1])key[1]=-1;if(key[1]>=0&&key[1]<key[0])swap(key[0],key[1]);auto [it,newg]=gid.emplace(key,G.size());if(newg)G.push_back({key});M comp=full&~(e|3u);comp^=1u<<(31-__builtin_clz(comp));assert(!(comp&3)&&!(comp>>(n-1))&&__builtin_popcount(comp)==2*K);P.push_back({it->second,comp>>2});}
 N=gs+G.size();cerr<<"DOMAIN rank="<<r<<" stars="<<ns<<" images="<<ni<<" groups="<<G.size()<<" outside="<<P.size()<<"\n";
 }
 vector<W> loads(const vector<U>&w,U prior,bool literal){
 const size_t Z=size_t(1)<<ell;vector<U>a(Z),b(Z),p(Z);vector<W>v(Z),q(Z),out(N);W totalM=0;
 // A binomial table with columns 0..15 is insufficient for C(16,8) only if
 // one indexes by 16; compute the actual split count from K by a recurrence.
 U m=1;for(int i=1;i<=K;i++)m=m*(K+i)/i;
 for(M A=(1u<<K)-1;A<=all;A=nxt(A)){int j=single[A];assert(j>=0);a[A]=w[j];b[A]=w[j+1];}
 zeta(a,false);zeta(b,false);
 #pragma omp parallel for schedule(static) if(Z>=1048576)
 for(size_t t=0;t<Z;t++)p[t]=a[t]*b[t];
 zeta(p,true);
 for(auto it:P){U z=p[it.comp];assert(z<=m*UNIT*UNIT);U g=prior*m*UNIT*w[gs+it.group];U d=z+g;assert(d>0);W u=SCALE/d;W matching=u*z;assert(matching<=SCALE);v[all^it.comp]+=u;out[gs+it.group]+=SCALE-matching;totalM+=matching;}
 if(literal){ // independently reconstruct every option at small ranks
 vector<W> direct(N);W tm=0;for(auto it:P){U z=0;for(M A=it.comp;A;A=(A-1)&it.comp)if(__builtin_popcount(A)==K)z+=w[single[A]]*w[single[it.comp^A]+1];assert(z==p[it.comp]);U g=prior*m*UNIT*w[gs+it.group];W u=SCALE/(z+g);for(M A=it.comp;A;A=(A-1)&it.comp)if(__builtin_popcount(A)==K){int i=single[A],j=single[it.comp^A]+1;W c=u*w[i]*w[j];direct[i]+=c;direct[j]+=c;tm+=c;}direct[gs+it.group]+=SCALE-u*z;}assert(tm==totalM);
 zeta(v,false);for(int lane=0;lane<2;lane++){for(size_t t=0;t<Z;t++)q[t]=v[t]*(lane?a[t]:b[t]);zeta(q,true);for(M A=(1u<<K)-1;A<=all;A=nxt(A)){int j=single[A]+lane;out[j]=q[all^A]*w[j];}}assert(out==direct);
 }else{zeta(v,false);for(int lane=0;lane<2;lane++){
 #pragma omp parallel for schedule(static) if(Z>=1048576)
 for(size_t t=0;t<Z;t++)q[t]=v[t]*(lane?a[t]:b[t]);zeta(q,true);for(M A=(1u<<K)-1;A<=all;A=nxt(A)){int j=single[A]+lane;out[j]=q[all^A]*w[j];}}
 }
 W l0=0,l1=0,g0=0;for(int j=0;j<ns;j++){assert(out[j]<=totalM);(j&1?l1:l0)+=out[j];}for(int j=gs;j<N;j++)g0+=out[j];assert(l0==totalM&&l1==totalM&&g0+totalM==W(P.size())*SCALE);
 cerr<<"LOADS matching_mass="<<double(totalM)/double(SCALE)<<" literal_check="<<literal<<"\n";return out;
 }
};
struct Route{
 Domain&d;Flow64 f;vector<int>src,sink;const L inf;
 Route(Domain&dd):d(dd),f(d.N+2,d.N,d.N+1),src(d.N),sink(d.gs),inf((2*L(d.P.size())+d.N+1)*FS){
 f.a.reserve(r>=9?55000000:2000000);
 for(int i=0;i<d.ns;i++){src[i]=f.add(f.S,i,0);sink[i]=f.add(i,f.T,FS);M m=d.s[i];for(int p=0;p<n-1;p++)if((m>>p&3)==1){int j=d.id[idx(m^(3u<<p))];if(j>=0&&j<d.ns)f.add(i,j,inf);}}
 for(int i=0;i<d.ni;i++){int j=d.ns+i;src[j]=f.add(f.S,j,0);sink[j]=f.add(j,f.T,L(fibre(d.I[i])-1)*FS);M m=d.I[i];for(int p=0;p<n-1;p++)if((m>>p&3)==2){int k=d.id[idx(m^(3u<<p))];if(k>=d.ns)f.add(j,k,inf);}}
 for(int i=0;i<(int)d.G.size();i++){int j=d.gs+i;src[j]=f.add(f.S,j,0);for(int k:d.G[i].key)if(k>=0)f.add(j,k,inf);}
 cerr<<"FLOW_GRAPH arcs="<<f.a.size()/2<<"\n";
 }
 pair<L,L> solve(const vector<W>&load,int samples){
 // Compute ceil(load/(samples*SCALE/FS)) exactly. This is a coordinatewise
 // upper bound on the rational load; routing it certifies the original sum.
 W den=W(samples)*(SCALE/FS);L H=0;vector<L>cap(d.N);
 for(size_t k=0;k<f.a.size();k+=2){f.a[k].c+=f.a[k^1].c;f.a[k^1].c=0;}
 for(int i=0;i<d.N;i++){W c=(load[i]+den-1)/den;assert(c<=W(inf));cap[i]=L(c);f.a[src[i]].c=cap[i];H+=cap[i];}assert(H<inf);
 L F=f.run(d.ns,d.ni,d.gs);assert(!f.bfs());vector<L>bal(f.head.size());L cut=0;
 for(size_t k=0;k<f.a.size();k+=2){auto a=f.a[k],b=f.a[k+1];assert(a.c>=0&&b.c>=0);bal[b.v]-=b.c;bal[a.v]+=b.c;if(f.level[b.v]>=0&&f.level[a.v]<0)cut+=a.c+b.c;}
 for(int i=0;i<(int)bal.size();i++)assert(bal[i]==(i==f.S?-F:i==f.T?F:0));assert(F==cut);
 for(int i=0;i<d.N;i++)assert(f.a[src[i]].c+f.a[src[i]^1].c==cap[i]);for(int i=0;i<d.gs;i++)assert(f.a[sink[i]].c+f.a[sink[i]^1].c==(i<d.ns?FS:L(fibre(d.I[i-d.ns])-1)*FS));
 L overload=0;for(int i=0;i<d.N;i++)if(f.level[i]>=0)overload+=cap[i];for(int i=0;i<d.gs;i++)if(f.level[i]>=0)overload-=i<d.ns?FS:L(fibre(d.I[i-d.ns])-1)*FS;assert(overload==H-F);
 return {H,F};
 }
};
int main(int argc,char**argv){int rank=argc>1?atoi(argv[1]):5,rounds=argc>2?atoi(argv[2]):20;double eta=argc>3?atof(argv[3]):0.25;U prior=argc>4?strtoull(argv[4],0,10):3;int threads=argc>5?atoi(argv[5]):4;assert(rank>=2&&rank<=9&&rounds>0&&rounds<=10000&&eta>0&&prior>0&&prior<=20);omp_set_num_threads(threads);
 Domain d(rank);Route rt(d);vector<int>count(d.N);vector<U>w(d.N,UNIT);vector<W>sum(d.N);L best=LLONG_MAX;const L base=d.ns+C[n-2][r-2];
 for(int t=1;t<=rounds;t++){
  auto cur=d.loads(w,prior,rank<=4);for(int i=0;i<d.N;i++)sum[i]+=cur[i];
  auto [H,F]=rt.solve(cur,1);L gap=H-F;best=min(best,gap);cout<<"CURRENT "<<t<<" H="<<H<<" F=cut="<<F<<" gap="<<gap<<"/"<<FS<<" upper="<<setprecision(12)<<base+double(gap)/FS<<endl;
  for(int i=0;i<d.N;i++){bool hit=rt.f.level[i]>=0;if(i>=d.gs){hit=true;for(int j:d.G[i-d.gs].key)if(j>=0&&rt.f.level[j]<0)hit=false;}count[i]+=hit;w[i]=max<U>(1,llround(UNIT*exp(-eta*count[i])));}
  if(t==1||t%5==0||t==rounds){auto [A,B]=rt.solve(sum,t);L g=A-B;best=min(best,g);cout<<"AVERAGE "<<t<<" H="<<A<<" F=cut="<<B<<" gap="<<g<<"/"<<FS<<" best="<<best<<"/"<<FS<<" upper="<<setprecision(12)<<base+double(g)/FS<<endl;}
  if(best==0)break;
 }
 cout<<"VERIFIED FACTORIZED rank="<<r<<" upper="<<base<<"+"<<best<<"/"<<FS<<endl;
}
