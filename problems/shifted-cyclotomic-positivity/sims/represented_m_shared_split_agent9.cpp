// Exact diagnostic of shared-target and represented-complement splits.
// Compile beside represented_m_direct_agent9.cpp: g++ -O3 -std=c++17 represented_m_shared_split_agent9.cpp -o check; ./check 350
#define main direct_diagnostic_main
#include "represented_m_direct_agent9.cpp"
#undef main
using Poly=vector<I>;
Poly series(const V&w,const V&n,int top){Poly p(top+1);p[0]=1;for(int z:w){assert(z>0);for(int i=z;i<=top;++i)p[i]+=p[i-z];}for(int z:n){assert(z>0);for(int i=top;i>=z;--i)p[i]-=p[i-z];}return p;}
void nonnegative(const Poly&p){for(I x:p)assert(x>=0);}
LL c2(const V&w,const V&n){assert(w.size()==n.size());int top=*max_element(n.begin(),n.end());LL checks=0;for(int mask=1;mask<(1<<w.size());++mask){vector<bool>p(top+1);p[0]=true;for(int i=0;i<int(w.size());++i)if(mask>>i&1)for(int j=w[i];j<=top;++j)p[j]=p[j]||p[j-w[i]];int cnt=0;for(int z:n)cnt+=p[z];assert(cnt>=__builtin_popcount(unsigned(mask)));++checks;}return checks;}
struct NewStats{LL cases=0,direct=0,shared_second=0,vY=0,uX=0,single=0,doub=0,residual=0,coeff=0,c2_checks=0,identity=0,pair_coeff=0,main_coeff=0;};
void verify_new(int C,int T,int U,int a,int b,int c,int u,int v,NewStats&out){
 int X=C-u,Y=C-v,M=C-1;V ins={a,b,c},w={1,a,b,c,u,v},n={M,C-a,C-b,C-c,X,Y},gaps={Y,C-a,C-b,C-c};int top=3*C-accumulate(w.begin(),w.end(),0);assert(top>=0);++out.cases;
 for(int i=0;i<4;++i)for(int j=0;j<4;++j)if(i!=j&&gaps[i]%u==0&&gaps[j]%v==0){++out.direct;return;}
 for(int i=0;i<4;++i)if(gaps[i]%u==0&&gaps[i]%v==0)for(int j=0;j<4;++j)if(i!=j&&rep2(u,v,gaps[j])){++out.shared_second;auto f=series({u,v},{gaps[i],gaps[j]},top);nonnegative(f);out.pair_coeff+=top+1;out.coeff+=coeffs(C,w);return;}
 bool vy=Y%v==0;int qidx=-1;if(vy){qidx=0;++out.vY;}else if(X%u==0){for(int j=1;j<4;++j)if(gaps[j]%v==0){qidx=j;break;}if(qidx>=0)++out.uX;}
 if(qidx<0){++out.residual;return;}
 int i0=-1;for(int i=0;i<3;++i)if(i+1!=qidx&&X%ins[i]==0){i0=i;break;}
 V w0={1,a,b,c,v},n0=n,n1=n;
 if(i0>=0){++out.single;int idx=i0+1;n0.erase(n0.begin()+idx);n1[idx]-=u;}
 else{++out.doub;assert(!vy&&X%u==0&&T==M&&U==X&&qidx==3&&X%c==0&&X%a!=0&&X%b!=0);assert(rep2(a,b,X-a)&&rep2(a,b,X-b));int K=X+C-a-b;n0={M,X,Y,C-c,K};n1={M,X,Y,C-c,X-a,X-b};}
 out.c2_checks+=c2(w,n1);Poly p=series(w,n,top),p0=series(w0,n0,top),p1=series(w,n1,top);nonnegative(p0);nonnegative(p1);nonnegative(p);out.main_coeff+=top+1;out.coeff+=top+1;
 for(int i=0;i<=top;++i){assert(p[i]==p0[i]+(i>=u?p1[i-u]:I(0)));++out.identity;}
}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):350;assert(5<=N&&N<=1000);vector<V>ds(N+1);for(int i=1;i<=N;++i)for(int j=i;j<=N;j+=i)ds[j].push_back(i);set<array<int,6>>cases;NewStats out;
 for(int C=5;C<=N;++C){int M=C-1;for(int X=C/2+1;X<=C-2;++X){int u=C-X;for(int typ=0;typ<2;++typ){int T=typ?M:X,U=typ?X:M;for(int a:ds[T])if(a>1&&2*a<C)for(int b:ds[T])if(b>=a&&2*b<C&&rep2(a,b,U))for(int c:ds[U])if(c>1&&2*c<C&&rep2(a,c,T)&&rep2(b,c,T)&&rep2(a,c,U)&&rep2(b,c,U)&&!rep3(a,b,c,C)&&!rep3(a,b,c,C-a)&&!rep3(a,b,c,C-b)&&!rep3(a,b,c,C-c))for(int v=2;2*v<C;++v){int Y=C-v;if(rep3(a,b,c,Y))continue;V w={1,a,b,c,u,v};if(!regular(C,w,ds)||!no_pair(C,w))continue;array<int,3>t={a,b,c};sort(t.begin(),t.end());if(!cases.insert({C,t[0],t[1],t[2],u,v}).second)continue;verify_new(C,T,U,a,b,c,u,v,out);}}}}
 cout<<"C <= "<<N<<"; distinguished triples "<<out.cases<<"; previous direct "<<out.direct<<"; shared second "<<out.shared_second<<"; v divides Y "<<out.vY<<"; u divides X "<<out.uX<<"; residual "<<out.residual<<"\n";
 cout<<"single splits "<<out.single<<"; double splits "<<out.doub<<"; original coefficient checks "<<out.coeff<<"; exact C2 subset checks "<<out.c2_checks<<"; pair-factor coefficient checks "<<out.pair_coeff<<"; main-term coefficient checks "<<out.main_coeff<<"; identity coefficient checks "<<out.identity<<" PASS\n";
}
