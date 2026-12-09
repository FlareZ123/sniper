/* Exact projective fourth-pencil census in F_(q^11), q=5 or 7.
   g++ -O3 -march=native -fopenmp -DPRIME=5 height_two_extension_census25.cpp -o e5
   OMP_NUM_THREADS=4 ./e5 27914974 5 25 12991405
   g++ -O3 -march=native -fopenmp -DPRIME=7 height_two_extension_census25.cpp -o e7
   OMP_NUM_THREADS=4 ./e7 1893969519 7 49 774288473
   OMP_NUM_THREADS=4 ./e7 1893969519 7 49 pencils
   No external table: generate the entire projective logarithm map every run.
   About 1.4 GB RAM at q=7, plus one bitset per worker. Do not define NDEBUG. */
#include <bits/stdc++.h>
#include <omp.h>
using namespace std; using U=uint32_t;using L=uint64_t;
#ifndef PRIME
#define PRIME 7
#endif
constexpr U Q=PRIME;
static_assert(Q==5||Q==7);
constexpr U powerq(int i){U x=1;while(i--)x*=Q;return x;}
constexpr U NRAW=powerq(11),N=(NRAW-1)/(Q-1),HALF=(N-1)/2,P4=powerq(4),P8=powerq(8),PPTS=(P4-1)/(Q-1),LPTS=Q+1;
constexpr L MASK=(1ull<<44)-1,ONES=0x11111111111ull,HIGH=0x88888888888ull;
L packTab[P4],scTab[Q][65536],subF[Q];U codeTab[Q][65536];int inv[Q];
vector<U> logs;vector<L> elo,ehi;L modpoly;double start;
inline L add(L a,L b){L x=a+b;L mask=(x+(8-Q)*ONES)&HIGH;return x-((mask>>3)*Q);}
inline L sc(L a,int s){return scTab[s][a&65535]|(scTab[s][(a>>16)&65535]<<16)|(scTab[s][a>>32]<<32);}
inline L neg(L a){return sc(a,Q-1);}
inline L sub(L a,L b){return add(a,neg(b));}
inline L pack(U a){U c=a%P4;a/=P4;U b=a%P4;a/=P4;return packTab[c]|(packTab[b]<<16)|(packTab[a]<<32);}
inline U code(L a,int s=1){return codeTab[s][a&65535]+P4*codeTab[s][(a>>16)&65535]+P8*codeTab[s][a>>32];}
inline int deg(L a){return (63-__builtin_clzll(a))/4;}
inline U idx(L a){assert(a);int d=deg(a);int s=inv[a>>(4*d)];return code(a,s)-powerq(d)+(powerq(d)-1)/(Q-1);}
inline U lg(L a){return logs[idx(a)];}
inline L mx(L a){return add((a<<4)&MASK,subF[a>>40]);}
inline L mul(L a,L b){L c=0;for(int j=10;j>=0;j--){c=mx(c);int s=(b>>(4*j))&15;if(s)c=add(c,sc(a,s));}return c;}
L powr(L a,L n){L c=1;while(n){if(n&1)c=mul(c,a);a=mul(a,a);n>>=1;}return c;}
inline L expn(U a){return mul(elo[a&65535],ehi[a>>16]);}
inline U diff(U a,U b){return a>=b?a-b:a+N-b;}
inline U hdiff(U a,U b){U d=a>b?a-b:b-a;return min(d,N-d);}
void setup(U f){assert(f<NRAW);for(U i=1;i<Q;i++)for(U j=1;j<Q;j++)if(i*j%Q==1)inv[i]=j;for(int i=0;i<P4;i++){int j=i;L z=0;for(int k=0;k<4;k++){z|=L(j%Q)<<(4*k);j/=Q;}packTab[i]=z;for(int s=0;s<Q;s++){L w=0;U c=0;for(int k=0;k<4;k++){int r=((z>>(4*k)&15)*s)%Q;w|=L(r)<<(4*k);c+=r*powerq(k);}scTab[s][z]=w;codeTab[s][z]=c;}}
 modpoly=pack(f);for(int i=0;i<Q;i++)subF[i]=sc(modpoly,(Q-i)%Q);L x=16;assert(powr(x,NRAW)==x);for(int r=0;r<Q;r++){int z=1;for(int i=10;i>=0;i--)z=(z*r+((modpoly>>(4*i))&15))%Q;assert(z);}L z=powr(x,N);assert(z&&deg(z)==0);U h=N;for(U p=2;p<=h/p;p++)if(h%p==0){assert(deg(powr(x,N/p))>0);while(h%p==0)h/=p;}if(h>1)assert(deg(powr(x,N/h))>0);cerr<<"field and projective primitive x PASS\n";
 elo.resize(65536);elo[0]=1;for(int i=1;i<65536;i++)elo[i]=mx(elo[i-1]);ehi.resize((N>>16)+1);ehi[0]=1;L g=mx(elo.back());for(int i=1;i<(int)ehi.size();i++)ehi[i]=mul(ehi[i-1],g);
}
void makeLogs(){logs.resize(N);
 // x has projective order N, proved above; hence exact exhaustive unique log table.
 #pragma omp parallel for schedule(static)
 for(int block=0;block<(int)ehi.size();block++){U a=U(block)<<16,b=min(N,a+65536);L z=ehi[block];for(U i=a;i<b;i++){logs[idx(z)]=i;z=mx(z);}}
 assert(logs[idx(1)]==0&&logs[idx(16)]==1);cerr<<"generated log table "<<omp_get_wtime()-start<<"s\n";
}
using C=array<int,4>; vector<C> point[5];int pidx[P4];vector<array<int,LPTS>> planes;
int ccode(C a){return a[0]+Q*a[1]+Q*Q*a[2]+Q*Q*Q*a[3];}
void setupGeom(){for(int d=1;d<=4;d++)for(int i=0;i<d;i++){int m=powerq(d-i-1);for(int c=0;c<m;c++){int n=c;C a{};a[i]=1;for(int j=i+1;j<d;j++){a[j]=n%Q;n/=Q;}if(d==4)pidx[ccode(a)]=point[d].size();point[d].push_back(a);}}
 assert(point[4].size()==PPTS&&point[3].size()==(Q*Q+Q+1)&&point[2].size()==LPTS);
 for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){vector<pair<int,int>> free;for(int k=i+1;k<4;k++)if(k!=j)free.push_back({0,k});for(int k=j+1;k<4;k++)free.push_back({1,k});for(int z=0;z<(int)powerq(free.size());z++){C a[2]{};a[0][i]=a[1][j]=1;int n=z;for(auto [r,c]:free){a[r][c]=n%Q;n/=Q;}array<int,LPTS> p{};p[0]=pidx[ccode(a[0])];p[1]=pidx[ccode(a[1])];for(int t=1;t<Q;t++){C b{};for(int k=0;k<4;k++)b[k]=(a[0][k]+t*a[1][k])%Q;p[t+1]=pidx[ccode(b)];}planes.push_back(p);}}
 assert(planes.size()==(Q*Q+1)*(Q*Q+Q+1));vector<int>seen(PPTS*PPTS);for(auto p:planes)for(int i=0;i<LPTS;i++)for(int j=i+1;j<LPTS;j++){int a=min(p[i],p[j]),b=max(p[i],p[j]);assert(a!=b&&++seen[a*PPTS+b]==1);}for(int i=0;i<PPTS;i++)for(int j=i+1;j<PPTS;j++)assert(seen[i*PPTS+j]==1);cerr<<"projective 2-plane enumeration PASS\n";
}
vector<L> basis(vector<L>a){L b[11]={};for(L x:a){while(x){int k=deg(x),c=x>>(4*k);if(!b[k]){b[k]=sc(x,inv[c]);break;}x=sub(x,sc(b[k],c));}}vector<L>r;for(int k=0;k<11;k++)if(b[k])r.push_back(b[k]);return r;}
vector<L> pts(const vector<L>&b){int d=b.size();assert(d>=1&&d<=4);L s[4][Q]={};for(int i=0;i<d;i++)for(int j=1;j<Q;j++)s[i][j]=sc(b[i],j);vector<L>ret;ret.reserve(point[d].size());for(C a:point[d]){L z=0;for(int i=0;i<d;i++)z=add(z,s[i][a[i]]);assert(z);ret.push_back(z);}return ret;}
vector<U> lgpts(const vector<L>&b){auto v=pts(b);vector<U>w;w.reserve(v.size());for(L x:v)w.push_back(lg(x));return w;}
vector<U> quot(const vector<L>&a,const vector<L>&b){auto x=lgpts(a),y=lgpts(b);vector<U>r;for(U u:x)for(U v:y)r.push_back(diff(u,v));sort(r.begin(),r.end());r.erase(unique(r.begin(),r.end()),r.end());return r;}
// All projective ratios in a 2-plane form one full PGL2 orbit modulo F*;
// inversion identifies pairs, so marking 28 pair differences suffices.
struct Marks{vector<L>bits;U missing=HALF;Marks():bits((HALF+64)/64){bits[0]=1;}
 inline bool has(U d)const{return bits[d>>6]>>(d&63)&1;}
 inline void put(U d){L &w=bits[d>>6],b=1ull<<(d&63);if(!(w&b)){w|=b;missing--;}}
 void mark4(const vector<L>&b){auto l=lgpts(b);for(auto &p:planes){U d=hdiff(l[p[0]],l[p[1]]);if(has(d))continue;for(int i=0;i<LPTS;i++)for(int j=i+1;j<LPTS;j++)put(hdiff(l[p[i]],l[p[j]]));}}
 void marksmall(const vector<L>&b){auto l=lgpts(b);for(int i=0;i<(int)l.size();i++)for(int j=i+1;j<(int)l.size();j++)put(hdiff(l[i],l[j]));}
};
vector<U> T;vector<vector<L>> W0;L a,b;
void initAB(L A,L B){a=A;b=B;assert(basis({1,a, b,mul(a,b)}).size()==4);T=quot({1,a},{1,b});assert(T.size()==LPTS*LPTS);W0.clear();for(U t:T){L u=expn(t);auto W=basis({1,a,u,mul(u,b)});assert(W.size()==3);W0.push_back(W);}}
int extend(L c,bool stopfull=true,bool quiet=false){Marks marked;U lc=lg(c);for(auto W:W0){auto l=lgpts(W);sort(l.begin(),l.end());for(U u:l)if(binary_search(l.begin(),l.end(),(u+lc)%N)){if(!quiet)cerr<<"BAD TRIPLE c="<<code(c)<<"\n";return -1;}}
 auto Ac=basis({1,a,c,mul(a,c)}),Bc=basis({1,b,c,mul(b,c)});assert(Ac.size()==4&&Bc.size()==4);auto Rc=quot(Ac,Bc);if(!quiet)cerr<<"good triple a="<<code(a)<<" b="<<code(b)<<" c="<<code(c)<<" Rc="<<Rc.size()<<"\n";int ct=0,ex=0;
 // Rank-four cases. Each W contains C by quotient criterion.
 for(U t:Rc){if(binary_search(T.begin(),T.end(),t))continue;L u=expn(t);marked.mark4({1,a,u,mul(u,b)});ct++;if(!quiet&&ct%5000==0)cerr<<"W="<<ct<<" missing="<<marked.missing<<" time="<<omp_get_wtime()-start<<"\n";if(stopfull&&!marked.missing)break;}
 // Exceptional rank-three cases; choose all one-point extensions containing C.
 if(marked.missing||!stopfull){vector<L>s;for(L v:pts({1,c})){L vp=idx(v)==idx(1)?c:1;U z=diff(lg(vp),lg(v));s.push_back(expn(z));}assert(s.size()==LPTS);for(auto W:W0){for(L w:pts(W)){for(L z:s){L extra=mul(w,z);auto V=W;V.push_back(extra);assert(basis(V).size()==4);marked.mark4(V);ex++;if(stopfull&&!marked.missing)break;}if(stopfull&&!marked.missing)break;}if(stopfull&&!marked.missing)break;}}
 if(!quiet)cerr<<"DONE c="<<code(c)<<" W="<<ct<<" ex="<<ex<<" missing="<<marked.missing<<" secs="<<omp_get_wtime()-start<<"\n";if(marked.missing){for(U d=1;d<=HALF;d++)if(!marked.has(d)){L r=expn(d);
 #pragma omp critical
 {cout<<"FOUND a="<<code(a)<<" b="<<code(b)<<" c="<<code(c)<<" d="<<code(r)<<" log="<<d<<" missing="<<marked.missing<<endl;}return 1;}abort();}return 0;}
void pencilCensus(int limit=0){
 // Enumerate all C scalar classes represented by a 2-space in the product span A*B; for a=x,b=x^2 this is F[alpha]_{<=3}.
 vector<pair<U,L>> cand;set<U> classes;int anis=0;vector<L> V={1,a,b,mul(a,b)};auto ll=lgpts(V);
 for(auto p:planes){bool ok=true;for(int j:p){auto x=point[4][j];if((x[0]*x[3]-x[1]*x[2])%int(Q)==0)ok=false;}anis+=ok;
  U rep=N;for(int i=0;i<LPTS;i++)for(int j=i+1;j<LPTS;j++)rep=min(rep,hdiff(ll[p[i]],ll[p[j]]));if(classes.insert(rep).second)cand.push_back({rep,expn(diff(ll[p[0]],ll[p[1]]))});
 }
 cerr<<"pencils "<<planes.size()<<" distinct scalar classes "<<cand.size()<<" anisotropic planes "<<anis<<"\n";
 atomic<int> done(0),bad(0),blocked(0),good(0);if(limit>0)cand.resize(min((int)cand.size(),limit));
 #pragma omp parallel for schedule(dynamic,1)
 for(int i=0;i<(int)cand.size();i++){int z=extend(cand[i].second,true,true);if(z<0)bad++;else if(z==0)blocked++;else good++;int n=++done;
  if(n%25==0||z>0){
   #pragma omp critical
   cerr<<"CENSUS done="<<n<<"/"<<cand.size()<<" bad="<<bad<<" noext="<<blocked<<" good="<<good<<" secs="<<omp_get_wtime()-start<<"\n";
  }
 }
 cerr<<"END CENSUS done="<<done<<"/"<<cand.size()<<" bad="<<bad<<" noext="<<blocked<<" good="<<good<<" secs="<<omp_get_wtime()-start<<"\n";
}
int main(int argc,char**argv){assert(argc>=5);start=omp_get_wtime();setup(stoul(argv[1]));setupGeom();makeLogs();L a=pack(stoul(argv[2])),b=pack(stoul(argv[3]));initAB(a,b);if(string(argv[4])=="pencils"){pencilCensus(argc>5?atoi(argv[5]):0);return 0;}L c=pack(stoul(argv[4]));assert(c&&deg(c)>0);extend(c);}
