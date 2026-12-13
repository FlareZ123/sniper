// A11 near-square rank-one closure, exact integer arithmetic.
// A61 projection caps and A112 dense-bin bound are stated in the accompanying proof.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using I = int64_t;
using std::max; using std::min; using std::vector;
I F(I m){return 1+(m+1)*(m+1)/4;}
I T(I m){return m*(m+1)/2;}
I cd(I a,I b){assert(a>=0&&b>0);return (a+b-1)/b;}
I inv(I x){if(x<1)return -1;I a=0;while(F(a+1)<=x)++a;return a;}
I Z(I c,I C){assert(C>=1);c=max<I>(0,c);I l=c/C,r=c%C;return 1+C*(F(l)-1)+r*(F(l+1)-F(l));}
vector<vector<I>> divisors;
vector<bool> prime;

// A61 balanced signed-layer bound after lifting the actual stabilizer.
I proj(I m,I h,I a,I c){
    const I K=2*m/7;
    I L=min(c,h%2?h-F(a):h/2);
    for(I p:divisors[h])if(p>2&&prime[p]){
        I B=0;while((B+1)*(B+1)<=4*p-5)++B;
        if(2*((B+1)/2)<=K)L=min(L,h/p*B);
    }
    if(L<=0)return 1;
    I z=Z(c,cd(L,2));
    if(h%2){
        I y=Z(c,max<I>(1,cd(min(L,h/2),2)));
        for(I n=h/2+1;n<=L;++n){
            I B=cd(h-n,2),e=min(c,max<I>(0,n-2*B));
            y=min(y,Z(c-e,B)+e);
        }
        z=max(z,y);
    }
    for(I d:divisors[h])if(d>=2&&2*(d-1)<=K){
        I e=d-2;
        if(d==h)for(I r=0;r<=a;++r)
            if(r+2*(h-F(r))<=K)e=min(e,h-F(r)-1);
        e=min(c,e);
        z=max(z,Z(c-e,max<I>(1,cd(h,2*d)))+e);
    }
    return z;
}

// Exact all-shift boundary budget for symmetric Vosper signed envelope.
I capsum(I s,I n,I b,I alpha){
    assert(n>=2*(2*s+1)&&b>0&&b<n&&alpha>=0);
    I beta=min(b,n-b),z=1,sum=0;
    for(I j=1;z<n;++j){
        I zz=(j==1)?2*s+1:min(n-1,j*(2*s+2)-2);
        if(z==n-1)zz=n;
        assert(zz>z&&zz<=n);
        sum+=(zz-z)*min(beta,j*alpha);z=zz;
    }
    return sum;
}

// A112 exact disjoint-pair cap, rewritten without its unrelated cutoff code.
bool dense_ex(I h,I n,I budget){
    if(n<2)return false;
    if(n>h/2+1&&(h+3)/2<=budget)return true;
    I z=1;
    for(I i=0;i<budget/2&&2*i+1<n;++i){
        I left=n-2*i,d=h;
        for(I q:divisors[h])d=min(d,(2*cd(left,q)-1)*q);
        if(d<=1)break;
        I beta=min(z,h-z),num=beta*(d-beta);
        I gain=num<=0?1:max<I>(1,cd(num,d-1));
        z+=gain;if(z>=h)return true;
    }
    return false;
}
I bincap(I m,I h){
    I lo=0,hi=min(h-1,m)+1;
    while(hi-lo>1){I mid=(lo+hi)/2;if(dense_ex(h,mid,2*m/7))hi=mid;else lo=mid;}
    return lo;
}
vector<I> capbin;
I Xloss(I h){if(h<=1||h%2==0)return 1;return max<I>(1,2*capbin[h]-h);}
// u=1, no order-four exception. Symmetric origin has at most a+1+(a mod 2).
I Yloss(I h){
    if(h<=1||h%2==0)return 1;
    I a=inv(h-1),o=a+1+a%2;
    return max<I>(1,max<I>(0,2*o-h)+2*max<I>(0,2*capbin[h]-h));
}
I loss(I m,I M,I D,bool Y){
    I ans=1;
    for(I h:divisors[M])if(h>=2&&h<=D&&h<=2*m+5)
        ans=max(ans,Y?Yloss(h):Xloss(h));
    return ans;
}

// Two-path character-level gate, using the new extreme-translate bound
// |each level of 2A'| <= D2-|A'|, and actual divisor loss maxima.
bool endpointgate(I m,I M,I D2,I a0){
    I a=m+2;
    if(a0<31||D2>=3*a0-1||D2>3*a-4)return false;
    I L=5;
    while(L*D2>=3*(L-1)*a0&&L<=a0)L+=2;
    if(L>a0)return false;
    I X=loss(m,M,D2-a0,false),Y=loss(m,M,D2-a0,true),XY=(X+Y)/2;
    for(I t=3;t<L;t+=2){
        I error=Y+2*XY+(2*t-4)*X;
        if(t*D2>=(4*t-2)*a0-t*error)return false;
    }
    return L*(D2-a0)<(L-1)*(2*a0-loss(m,M,(D2-a0)/(L-1),true));
}

int main(){
    const I H=2*(F(285)-1);
    divisors.resize(H+1);prime.assign(H+1,true);prime[0]=prime[1]=false;
    for(I d=1;d<=H;++d)for(I h=d;h<=H;h+=d){
        divisors[h].push_back(d);if(d>1&&h>d)prime[h]=false;
    }
    I weak=0,weakmin=INT64_MAX,orders=0,profs=0,checks=0,margin=INT64_MAX;
    for(I m=64;m<=285;++m){
        I k=cd(m,2),ml=F(m-1)+1;ml+=ml%2;
        I hi=k*(k+1)-2;
        for(I M=ml;M<=hi;M+=2)for(I b=T(k-1)+2;b<T(k);++b){
            I diff=b*(M-b)-capsum(k,M,b,b-T(k-1)-1);
            ++weak;weakmin=min(weakmin,diff);assert(diff>0);
        }
        if(m%2==0)continue;
        for(I M=k*k+1+(k*k+1)%2;M<=hi;M+=2){
            ++orders;vector<I> l[2];const auto& ds=divisors[M];
            for(int i=0;i<2;++i){
                I s=k-1+i;l[i].resize(ds.size(),0);
                for(I j=0;j<(I)ds.size();++j){
                    I h=ds[j];if(h<=1||h==M)continue;
                    I q=M/h,lb=q,A=min({s,(h-1)/2,inv(h-1),inv((F(m)-1)/q)});
                    for(I a=0;a<=A;++a){
                        if(prime[h]&&T(a)+1>=h)continue;
                        if(h%2==0&&a<=2*m/7&&F(a)>h/2)continue;
                        I c=s-a;
                        if((q==2||q==3||q==4)&&c<2)continue;
                        I z=max(c+1,proj(m,h,a,c));lb=min(lb,z);++profs;
                    }
                    l[i][j]=lb;
                }
                // Actual stabilizers may differ between the two halves.
                for(I j=0;j<(I)ds.size();++j){
                    I h=ds[j];if(h<=1||h==M)continue;
                    I lb=l[i][j];
                    for(I t=j+1;t<(I)ds.size();++t){
                        I d=ds[t];if(d<M&&d%h==0)lb=min(lb,l[i][t]*(d/h));
                    }
                    l[i][j]=lb;
                }
            }
            for(I j=0;j<(I)ds.size();++j){
                I h=ds[j];if(h<=1||h==M)continue;
                I q=M/h,delta=l[0][j]+l[1][j]-q-2;
                ++checks;margin=min(margin,delta);assert(delta>=0);
            }
        }
    }
    I skew=0,skewmin=INT64_MAX,endpoint=0,minarc=INT64_MAX,minwrap=INT64_MAX;
    for(I k=33;k<=143;k+=2){
        I M=k*k+1,m=2*k-1;
        for(I b=T(k)+1;b<T(k+1)-1;++b){
            I diff=b*(M-b)-capsum(k+1,M,b,b-T(k));
            ++skew;skewmin=min(skewmin,diff);assert(diff>0);
        }
        capbin.assign(2*m+6,0);
        for(I h:divisors[M])if(h>=3&&h%2&&h<=2*m+5)capbin[h]=bincap(m,h);
        I a=m+2,D2=2*a+3,log=0;
        while(8*(I(1)<<(2*(log+1)))<=M*M)++log;
        I a0=a-2*(log+1),J=(D2-a0)/2,J2=(D2-a)/2;
        assert(endpointgate(m,M,D2,a0));
        I arc=M-12*J,wrap=M-(k*J2-k*(k-1)/2);
        assert(arc>0&&wrap>0);++endpoint;minarc=min(minarc,arc);minwrap=min(minwrap,wrap);
    }
    std::cout<<"weak rows="<<weak<<" min="<<weakmin<<"\n"
             <<"order rows="<<orders<<" projection profiles="<<profs<<" overlap checks="<<checks<<" min="<<margin<<"\n"
             <<"skew rows="<<skew<<" min="<<skewmin<<"\n"
             <<"endpoint rows="<<endpoint<<" minarc="<<minarc<<" minwrap="<<minwrap<<" PASS\n";
}
