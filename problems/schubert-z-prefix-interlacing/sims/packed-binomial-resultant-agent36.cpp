#include <gmpxx.h>
#include <iostream>
#include <vector>
#include <string>
#include <cassert>
using namespace std;using Z=mpz_class;
int main(){int dq,dl,dm,da,db,bits;cin>>dq>>dl>>dm>>da>>db>>bits;int N=dq+dl;vector<Z> q(dq+1),l(dl+1);size_t maxexp=(size_t)(dm+1)*(da+1)*(db+1);cerr<<"matrix "<<N<<" packed bits "<<maxexp*bits<<"\n";
 auto read=[&](vector<Z>&v){for(auto &a:v){int count;cin>>count;while(count--){int i,j,k;string z;cin>>i>>j>>k>>z;Z x(z);x<<=((size_t)i+(dm+1)*(j+(da+1)*k))*bits;a+=x;}}};read(q);read(l);
 auto trim=[](vector<Z>&v){while(!v.empty() && v.back()==0)v.pop_back();};
 auto powz=[](const Z&a,int d){assert(d>=0);Z x;mpz_pow_ui(x.get_mpz_t(),a.get_mpz_t(),d);return x;};
 auto prem=[&](vector<Z> f,const vector<Z>&g){assert(!g.empty());int df=(int)f.size()-1,dg=(int)g.size()-1;if(df<dg)return f;int n=df-dg+1;Z lc=g.back();while(!f.empty() && (int)f.size()-1>=dg){int j=(int)f.size()-1-dg;Z a=f.back();for(auto& x:f)x*=lc;for(int k=0;k<=dg;k++)f[j+k]-=a*g[k];trim(f);n--;}if(n){Z z=powz(lc,n);for(auto& x:f)x*=z;}return f;};
 // Brown's subresultant PRS, scalar subresultants.
 int sign=1;vector<Z> f=q,g=l;if(dq<dl){swap(f,g);if((dq*dl)%2)sign=-1;}
 int nf=(int)f.size()-1,ng=(int)g.size()-1,d=nf-ng;
 vector<Z> h=prem(f,g);if((d+1)%2)for(auto&x:h)x=-x;
 Z lc=g.back(),cc=-powz(lc,d),scalar=-cc;int j=0;
 while(!h.empty()){int k=(int)h.size()-1;f=move(g);g=move(h);d=ng-k;ng=k;Z b=-lc*powz(cc,d);h=prem(f,g);for(auto&x:h){assert(mpz_divisible_p(x.get_mpz_t(),b.get_mpz_t()));mpz_divexact(x.get_mpz_t(),x.get_mpz_t(),b.get_mpz_t());}lc=g.back();if(d>1){Z num=powz(-lc,d),den=powz(cc,d-1);assert(mpz_divisible_p(num.get_mpz_t(),den.get_mpz_t()));mpz_divexact(cc.get_mpz_t(),num.get_mpz_t(),den.get_mpz_t());}else cc=-lc;scalar=-cc;cerr<<"subresultant "<<j++<<" degree "<<ng<<" bits "<<mpz_sizeinbase(scalar.get_mpz_t(),2)<<"\n";}
 Z r=ng==0?sign*scalar:Z(0);if(r==0){cout<<"ZERO\n";return 0;}
 Z base=Z(1)<<bits,half=Z(1)<<(bits-1),digit;size_t pos=0,neg=0,count=0;int mi=dm,mj=da,mk=db,Mi=0,Mj=0,Mk=0;
 for(size_t e=0;e<maxexp && r!=0;e++){mpz_fdiv_r_2exp(digit.get_mpz_t(),r.get_mpz_t(),bits);mpz_fdiv_q_2exp(r.get_mpz_t(),r.get_mpz_t(),bits);if(digit>=half){digit-=base;r+=1;}if(digit==0)continue;int i=e%(dm+1),j=(e/(dm+1))%(da+1),k=e/((size_t)(dm+1)*(da+1));if(digit>0)pos++;else neg++;count++;mi=min(mi,i);mj=min(mj,j);mk=min(mk,k);Mi=max(Mi,i);Mj=max(Mj,j);Mk=max(Mk,k);cout<<i<<" "<<j<<" "<<k<<" "<<digit<<"\n";}
 assert(r==0);cerr<<"coeffs "<<count<<" positive "<<pos<<" negative "<<neg<<" minexp "<<mi<<","<<mj<<","<<mk<<" maxexp "<<Mi<<","<<Mj<<","<<Mk<<"\n";
}
