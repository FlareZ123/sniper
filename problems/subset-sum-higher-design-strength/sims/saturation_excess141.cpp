#include <bits/stdc++.h>
using namespace std; using ll=long long; using I=__int128_t;
string ss(I n){if(n==0)return "0";bool neg=n<0;if(neg)n=-n;string s;while(n){s+=char('0'+n%10);n/=10;}if(neg)s+='-';reverse(s.begin(),s.end());return s;}
ll mod(ll a,ll b){return (a%b+b)%b;}
ll inv(ll a,ll m){ll r=m,s=a,x=0,y=1;while(s){ll q=r/s;ll tmp=r-q*s;r=s;s=tmp;tmp=x-q*y;x=y;y=tmp;}assert(r==1);return mod(x,m);}
int main(int argc,char**argv){ll maxQ=argc>1?atoll(argv[1]):3199,minQ=argc>2?atoll(argv[2]):3; assert(maxQ<=3199 && minQ>=3);if(!(minQ&1))minQ++;
I nk=0,ne=0,nr=0,div=0,order=0,cd=0,hc=0,pass=0;
for(ll Q=minQ;Q<=maxQ;Q+=2){vector<ll> inverses(Q,-1);for(ll i=1;i<Q;i++)if(gcd(i,Q)==1)inverses[i]=inv(i,Q);
for(ll K=-12*Q;K<=12*Q;K++){if(gcd(abs(K),Q)!=1||K==Q||K==-Q)continue;ll T=Q*Q-K*K,m=K-3*Q;assert(abs(m)*3200>Q);ll em=(221*Q*Q*3200-1)/(100001*(abs(m)*3200-Q));if(!em)continue;nk++;
for(ll e=1;e<=em;e++){ll eta=T>0?-e:e;if(inverses[mod(eta,Q)]<0)continue;ne++;
// 0<abs(eta)*abs(mD-eta)<221 Q^2. First use a safe upper bound; check exactly below.
ll Dmax=(221*Q*Q-1+e*e)/(e*abs(m));if(Dmax<100001)continue;
// Also D>3200*e/Q by the square gap bound. Enforce odd D in both limits.
ll Dmin=max(100001LL,3200*e/Q+1);if(Dmin>Dmax)continue;
I tmp=(I)T*(eta+2*Q);if(tmp<0)tmp=-tmp;assert(tmp>0 && tmp<=LLONG_MAX);ll F=(ll)tmp;
ll dmin=2*Q*Dmin+eta,dmax=2*Q*Dmax+eta;assert(dmin>0 && dmax>=dmin);
ll rmin=F/dmax+(F%dmax!=0),rmax=F/dmin;if(rmin>rmax)continue;
ll res=mod((F%Q)*inverses[mod(eta,Q)],Q);ll r0=rmin+mod(res-rmin,Q);if(r0>rmax)continue;
nr+=(rmax-r0)/Q+1;
for(ll f=r0;f<=rmax;f+=Q){if(F%f)continue;div++;ll d=F/f;if((d-eta)%(2*Q))continue;ll D=(d-eta)/(2*Q);assert(D>=Dmin && D<=Dmax);if(!(D&1)||gcd(D,Q)!=1||gcd(D,e)!=1)continue;
I gap=(I)eta*(m*D-eta);if(!gap||gap>=221*(I)Q*Q||gap<=-221*(I)Q*Q)continue;
ll S=D*Q+eta;if(S<=0)continue;
if(mod((S%Q)*(S%Q)%Q-(D%Q)*(D%Q)%Q*(K%Q)*(K%Q)%Q,Q))continue;
order++;
I cnum=(I)e*d;ll tden=abs(T);ll g=gcd((ll)(cnum%tden),tden);I c=cnum/g;ll t=tden/g;
if(((I)(D-1)*(D-2))%c || ((I)eta+Q*(4-2*D))%c)continue;cd++;
I H=(I)D*D*t-c;
if(H<=10000000||H%Q)continue;
if((I)D*D*t<=199990*c)continue;
hc++;
// Exact bound and necessary ratios; output for terminal p reconstruction.
cout<<Q<<' '<<K<<' '<<eta<<' '<<D<<' '<<ss(c)<<' '<<t<<' '<<ss(H)<<' '<<S<<'\n';pass++;
}
}
}
if(Q%100==99)cerr<<"through Q="<<Q<<" k="<<ss(nk)<<" eta="<<ss(ne)<<" divtests="<<ss(nr)<<" divisors="<<ss(div)<<" order="<<ss(order)<<" cdiv="<<ss(cd)<<" Hpass="<<ss(hc)<<endl;
}
cerr<<"FINAL "<<minQ<<".."<<maxQ<<" k="<<ss(nk)<<" eta="<<ss(ne)<<" divtests="<<ss(nr)<<" divisors="<<ss(div)<<" order="<<ss(order)<<" cdiv="<<ss(cd)<<" Hpass="<<ss(hc)<<" emitted="<<ss(pass)<<endl;
}
