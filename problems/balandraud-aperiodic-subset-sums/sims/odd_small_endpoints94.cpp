#define main half_main
#include "odd_small_half94.cpp"
#undef main
int main(){for(int i=1;i<10000;++i)for(int j=i;j<10000;j+=i)ds[j].push_back(i);for(int i=2;i<10000;++i)if(ds[i].size()==2)for(int j=i;j<10000;j+=i)ps[j].push_back(i);
I gen=0,gfail=0,ep=0,efail=0,full=0,ffail=0,env=0,vfail=0;int gm=0,em=0,fm=0,vm=0;
for(int M=57;M<10000;M+=6){if(ps[M].size()<2)continue;int m0=1,mmax=root(4*M-5),k=root(M);while(2*F(m0)<=M+1)++m0;for(int m=m0;m<=mmax;++m){for(int p:ps[M])if(p>=5){int h=M/p;if(h==1)continue;++gen;if(m/2-1<=cap(M,h,m)){++gfail;gm=M;}}
if(m<2*k-1)continue;for(int h:ds[M])if(h>=3&&h<M){int q=M/h,A=cap(M,h,m);if(ds[h].size()==2)A=std::min(A,(root(8*h-15)-1)/2);int L=h;for(int l:ps[h])L=std::min(L,l==3?h/3+1:h/l*root(4*l-5));
if(q>=5){for(int a=0;a<=A;++a){int z=signedZ(h,m,std::max(0,k-1-a),a);++ep;if(2*z<q+2){++efail;em=M;}if(h>=5&&M==k*k+k+1&&k%2==1&&q>=13){++full;if(z<q){++ffail;fm=M;}}}}
for(int s=k;s<=k+1&&s<=m;++s){int e=std::max(2,2*((2*s-2*A+2*L-1)/(2*L)));++env;if(e*h<=2*s+2){++vfail;vm=M;}}
}}}
printf("generation %lld bad %lld max %d; endpoint half %lld bad %lld max %d; full %lld bad %lld max %d; envelope %lld bad %lld max %d\n",(long long)gen,(long long)gfail,gm,(long long)ep,(long long)efail,em,(long long)full,(long long)ffail,fm,(long long)env,(long long)vfail,vm);
assert(gfail==0&&em==675&&fm==651&&vm==63);
return 0;}
