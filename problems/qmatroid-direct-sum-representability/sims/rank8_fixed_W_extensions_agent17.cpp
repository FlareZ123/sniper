// Exhaustive E-projective extensions of a fixed E-two-space W in L=GF(4^18).
#define main trace_search_main
#include "rank8_trace_search_agent17.cpp"
#undef main
#include <numeric>
constexpr int KQ=1<<18,KM=KQ-1;
int klog[KQ],kexp[KM],ksc[4][KQ];
int low(U x){int a=0;for(int i=0;i<9;i++)a|=(digit(x,i)&3)<<(2*i);return a;}
int high(U x){int a=0;for(int i=0;i<9;i++)a|=(digit(x,i)>>2)<<(2*i);return a;}
U combine(int a,int b){U x=0;for(int i=0;i<9;i++)x|=U(((a>>(2*i))&3)|(((b>>(2*i))&3)<<2))<<(4*i);return x;}
int krho(int a){int h=a>>16;return ((a<<2)&KM)^h^(h<<8);}
int kmul0(int a,int b){int x=0;for(int i=8;i>=0;i--)x=krho(x)^ksc[(b>>(2*i))&3][a];return x;}
int kmul(int a,int b){if(!a||!b)return 0;int x=klog[a]+klog[b];return kexp[x>=KM?x-KM:x];}
int kinv(int a){assert(a);return kexp[klog[a]?KM-klog[a]:0];}
void kinit(){for(int c=0;c<4;c++)for(int a=0;a<KQ;a++)for(int i=0;i<9;i++)ksc[c][a]|=m4[c][(a>>(2*i))&3]<<(2*i);std::fill(klog,klog+KQ,-1);int x=1;for(int i=0;i<KM;i++){assert(klog[x]==-1);klog[x]=i;kexp[i]=x;x=kmul0(x,6);}assert(x==1);}
int det(U x,U y){return kmul(low(x),high(y))^kmul(high(x),low(y));}
struct KBasis{int p[9]{},n=0;bool add(int x){for(int i=0;i<9;i++)if(int a=(x>>(2*i))&3){if(p[i])x^=ksc[a][p[i]];else{p[i]=ksc[iv[a]][x];n++;return true;}}return false;}int quotient(int x)const{int c=0,j=0;for(int i=0;i<9;i++){int a=(x>>(2*i))&3;if(p[i]){x^=ksc[a][p[i]];}else{c|=a<<(2*j);j++;}}return c;}};
int scale3(int a,int x){int r=0;for(int j=0;j<3;j++)r|=m4[a][(x>>(2*j))&3]<<(2*j);return r;}
bool indep[64][64];uint8_t good[1<<24];
void masks(){for(int a=1;a<64;a++)for(int b=1;b<64;b++)indep[a][b]=b!=a&&b!=scale3(2,a)&&b!=scale3(3,a);for(int A=0;A<64;A++)for(int B=0;B<64;B++)if(indep[A][B])for(int C=0;C<64;C++)for(int D=0;D<64;D++)if(indep[C][D]){bool yes=true;for(int a=1;a<4;a++)if(!indep[A^scale3(a,C)][B^scale3(a,D)]){yes=false;break;}if(yes)good[A|(B<<6)|(C<<12)|(D<<18)]=1;}}
struct Filter{int f[7][16];};
std::vector<Filter> make_filters(U w,int r,const std::array<U,7>&basis){std::vector<U> v={w};for(int a=0;a<16;a++)v.push_back(1^scale(w,a));std::vector<Filter> out;U W[4]={1,4,w,scale(w,4)};for(auto u:v){KBasis H;for(auto z:W)H.add(det(u,z));if(H.n!=3)return {};for(auto z:W)H.add(kmul(r,det(u,z)));if(H.n!=6)return {};Filter m{};for(int j=0;j<7;j++)for(int a=0;a<16;a++){U e=scale(basis[j],a),te=scale(e,4);int p=det(u,e),q=det(u,te);m.f[j][a]=H.quotient(p)|(H.quotient(kmul(r,p))<<6)|(H.quotient(q)<<12)|(H.quotient(kmul(r,q))<<18);}out.push_back(m);}return out;}
bool literal(U w,U e,int r,int* nbad=nullptr){U s[5]={1,4,w,scale(w,4),e};int bad=0;for(int c=0;c<256;c++){U u=e;for(int j=0;j<4;j++)u^=scale(s[j],(c>>(2*j))&3);KBasis T;for(auto v:s)T.add(det(u,v));if(T.n!=4){if(!nbad)return false;bad++;continue;}for(auto v:s)T.add(kmul(r,det(u,v)));if(T.n!=8){if(!nbad)return false;bad++;}}if(nbad)*nbad=bad;return !bad;}
U original_w(){int r[13];r[0]=1;for(int i=1;i<13;i++)r[i]=krho(r[i-1]);int A=1^r[6]^ksc[2][r[12]],B=ksc[2][r[2]]^r[4]^ksc[2][r[10]],b=kmul(B,kinv(A)),a=kmul(r[6],b)^r[4];return combine(r[2]^kmul(a,r[6]),ksc[3][a]);}
#ifndef FIXED_W_NO_MAIN
int main(int argc,char**argv){init();kinit();masks();U w=argc>1?strtoull(argv[1],nullptr,0):original_w();int r=argc>2?atoi(argv[2]):4;int start=argc>3?atoi(argv[3]):0,end=argc>4?atoi(argv[4]):7;assert(0<=start&&start<end&&end<=7);Basis B;assert(B.add(1));if(!B.add(w)){std::cout<<"W dimension<2\n";return 0;}std::array<U,7> basis;int n=0;for(int j=0;j<9;j++){U x=1ULL<<(4*j);if(B.add(x))basis[n++]=x;}assert(n==7);auto F=make_filters(w,r,basis);std::cout<<"w="<<w<<" lo="<<low(w)<<" hi="<<high(w)<<" r="<<r<<" filters="<<F.size()<<"\n";if(F.empty()){std::cout<<"W already fails\n";return 0;}
 uint64_t survivors[18]{},wins=0,tested=0;int best=10000;auto t0=std::chrono::steady_clock::now();for(int p=start;p<end;p++){uint64_t total=1ULL<<(4*(6-p));for(uint64_t a=0;a<total;a++){int coeff[7]{};coeff[p]=1;for(int j=p+1;j<7;j++)coeff[j]=(a>>(4*(j-p-1)))&15;tested++;int v=0;for(;v<17;v++){int x=0;for(int j=p;j<7;j++)x^=F[v].f[j][coeff[j]];if(!good[x])break;survivors[v]++;}if(v!=17)continue;U e=0;for(int j=p;j<7;j++)e^=scale(basis[j],coeff[j]);int bad=0;if(literal(w,e,r,argc>5?nullptr:&bad)){wins++;std::cout<<"WIN w="<<w<<" e="<<e<<" r="<<r<<"\n";std::cout.flush();}if(argc<=5&&bad<best){best=bad;std::cout<<"best bad="<<bad<<" e="<<e<<"\n";}}std::cout<<"pivot "<<p<<" total "<<tested<<" survive-W "<<survivors[16]<<" wins "<<wins<<" time "<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t0).count()<<" sec\n";std::cout.flush();}std::cout<<"filter cumulative ";for(int i=0;i<17;i++)std::cout<<survivors[i]<<" ";std::cout<<"\nFINAL "<<tested<<" W survivors "<<survivors[16]<<" wins "<<wins<<" best "<<best<<"\n";return 0;}
#endif
