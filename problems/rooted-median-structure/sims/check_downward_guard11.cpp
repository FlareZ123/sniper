#include <cstdio>
#include <cstdint>
#include <vector>
using namespace std;
using U=uint32_t;
int d=4,N=1<<d;
bool iso(U F){for(int x=0;x<N;x++)if(F>>x&1){int n=0;for(int i=0;i<d;i++)if(F>>(x^(1<<i))&1)n|=1<<i;for(int y=0;y<N;y++)if(x!=y&&(F>>y&1)&&!((x^y)&n))return false;}return true;}
bool am(U F){if(!iso(F))return false;for(int i=0;i<d;i++){int b=1<<i;U H=0;for(int x=0;x<N;x++)if(!(x&b)&&(F>>x&1)&&(F>>(x|b)&1))H|=1u<<x;if(!iso(H))return false;}return true;}
bool nobad(U F){for(int m=0;m<N;m++)if(__builtin_popcount(m)==3)for(int c=0;c<N;c++)if(!(c&m)){int a=0,miss=-1;for(int s=m;;s=(s-1)&m){if(F>>(c|s)&1)a++;else miss=s;if(!s)break;}if(a==7&&__builtin_popcount(miss)<=1)return false;}return true;}
int main(){long count=0,checks=0,nontrivial=0;for(U F=1;F<(1u<<N);F++){if(!(F>>3&1)||!am(F)||!nobad(F))continue;count++;vector<int> C,L,R,D;for(int x=0;x<N;x+=4){if(F>>(x|3)&1)C.push_back(x);if(F>>(x|2)&1)L.push_back(x);if(F>>(x|1)&1)R.push_back(x);if(F>>x&1)D.push_back(x);}if(L.empty()||R.empty())continue;int A=N-4,B=N-4;for(int x:L)A&=x;for(int x:R)B&=x;int U0=N-4,V=N-4;bool u=false,v=false;for(int x:D){if((x&A)==A){u=true;U0&=x;}if((x&B)==B){v=true;V&=x;}}if(!u||!v)continue;checks++;if(A!=0&&B!=0)nontrivial++;for(int p=4;p<N;p*=2){if((A&p)&&(F>>((A^p)|3)&1)&&!(V&p)){printf("FAIL F=%u A=%d B=%d V=%d p=%d\n",F,A,B,V,p);return 1;}if((B&p)&&(F>>((B^p)|3)&1)&&!(U0&p)){printf("FAIL reverse\n");return 1;}}}printf("AM NoBad with fixed top=%ld, diamonds=%ld, both guards nonempty=%ld, all PASS\n",count,checks,nontrivial);}
