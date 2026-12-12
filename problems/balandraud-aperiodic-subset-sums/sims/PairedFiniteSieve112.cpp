#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <map>
#include <vector>
using I=int64_t;
I F(I n){return 1+(n+1)*(n+1)/4;}
I Q(I c,I L){I n=c/L,r=c%L;return 1+(L-r)*(F(n)-1)+r*(F(n+1)-1);}
I isqrt(I x){if(x<0)return -1;I y=sqrtl((long double)x);while((y+1)*(y+1)<=x)++y;while(y*y>x)--y;return y;}
std::vector<I> div4(I M){std::vector<I> v;for(I i=1;i*i<=M;++i)if(M%i==0){if(i%4==0&&i<M)v.push_back(i);I j=M/i;if(j!=i&&j%4==0&&j<M)v.push_back(j);}return v;}
int main(int argc,char**argv){I lower=argc>1?atoll(argv[1]):14, upper=argc>2?atoll(argv[2]):512;I total[2]={},nprof=0;std::map<I,std::pair<I,I>> count;for(I m=lower;m<upper;++m){I f=F(m),lo=std::max(I(100),F(m-1)+1),hi=f-1+(2*m-3)/4;for(I M=(lo+3)/4*4;M<=hi;M+=4){I D=std::max(I(1),M-f+1),v2=2*m-3-4*D;if(v2<0)continue;I v=isqrt(v2);if((v-m)&1)--v;if(v<0)continue;auto hs=div4(M);for(I R:{2,4,8}){if(M%R||m>2*(M/R-1)||M*(R-1)>=f*R)continue;++nprof;for(int kind=0;kind<2;++kind){I b=kind==0?4:(m+v)/4+2;for(I h:hs){I q=M/h,p2=std::max(I(2),R/(q&-q));if(h%p2)continue;I Lj=kind==0?3*h/4:h/2,L=std::min(Lj,2*h/p2);I amax=std::min({m,Lj-(kind==0?3:2),2*(h/p2-1),isqrt(4*std::min(h-1,(f-1)/q)-1)-1});I amin=std::max(I(0),m-b-q+2);for(I a=amin;a<=amax;++a){I c=std::max(I(0),m-a-b); if(kind==1){c=std::max({c,I(1),(3*(m-a)-v+3)/4-2,(2*(m-a)+2)/3-2});} I z=std::max(c+1,Q(c,L)); if(kind==1){I p=h/4; I c1=std::max((c+1)/2,(m-a+1)/2-1),c2=std::max(I(0),c-c1);z=std::max(z,Q(c1,p)+Q(c2,p)-1);}if(z>=q)continue;I B=std::max(F(a),h-h/p2);if((q-z)*(h-B)<D||h*z+(q-z)*B>=f)continue;++total[kind];if(kind==0)++count[m].first;else ++count[m].second;printf("%d %lld %lld %lld %lld %lld %lld %lld %lld %lld %lld %lld %lld %lld\n",kind,(long long)m,(long long)M,(long long)D,(long long)v,(long long)R,(long long)b,(long long)h,(long long)q,(long long)p2,(long long)L,(long long)a,(long long)z,(long long)B);}}}}}}fprintf(stderr,"profiles %lld residual %lld %lld\n",(long long)nprof,(long long)total[0],(long long)total[1]);for(auto [m,p]:count)fprintf(stderr,"m=%lld %lld %lld\n",(long long)m,(long long)p.first,(long long)p.second);}
