// Extension of Agent99's rational dyadic certificate: all four facet-pair types,
// including parallel double cuts; retain up to six nonnegative dilation hinges.
#include <array>
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string>
using namespace std;
using I=__int128_t;
using A=array<int,4>;
int L=7, num=12, den=5;
constexpr int K=6;
long long nodes=0, leaves=0, mixed=0;
string dec(I x){if(x==0)return "0";string s;while(x){s.push_back('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
// -1 exterior, +1 interior up to measure-zero hyperplanes, 0 mixed.
int classify(int t,const A& z,int M){
    const int a=z[0],b=z[1],c=z[2],d=z[3];
    if(t==3){
        int u=abs(a-c),v=abs(b-d);
        if(u+v+2<=M)return -1;
        if(max(0,u-1)+max(0,v-1)>=M)return 1;
        return 0;
    }
    bool inside=true;
    if(t==0||t==1){
        if(a+b>=M)return -1;
        if(a+b+2>M)inside=false;
    }
    if(t==0){
        if(c+d>=M||a+c>=M)return -1;
        if(c+d+2>M||a+c+2>M)inside=false;
    }else if(t==1){
        if(d+1-b-c<=0&&a+1-c<=0&&a+b+2-d-c<=0)return -1;
        if(!(d-b-c-2>=0||a-c-1>=0||a+b-d-c-2>=0))inside=false;
    }else{
        bool m_good=(b>=a+1||b>=c+1||d>=a+1||d>=c+1);
        bool m_bad=(b+1<=a&&b+1<=c&&d+1<=a&&d+1<=c);
        bool p_good=(a+c>=M||a>=b+1||c>=d+1||b+d+2<=M);
        bool p_bad=(a+c+2<=M&&a+1<=b&&c+1<=d&&b+d>=M);
        if(m_bad||p_bad)return -1;
        if(!m_good||!p_good)inside=false;
    }
    return inside?1:0;
}
void rows(int t,int a,int b,int c,int d,int M,A& x,A& y){
    if(t<2)x={M,-a,-b,a+b-M};
    else x={a,M-a,-b,b-M};
    if(t==0)y={-c,M,-d,c+d-M};
    else if(t==1||t==3)y={c,M-c,-d,d-M};
    else y={c,-d,M-c,d-M};
}
I visit(int t,const A& z,int depth){
    ++nodes;int M=1<<depth;int cl=classify(t,z,M);if(cl<0)return 0;
    long long es=0;int emin=0,emax=0,common=4095;
    if(cl>0){
        emin=2*M*M;
        for(int mask=0;mask<16;++mask){
            A x,y;rows(t,z[0]+(mask&1),z[1]+((mask>>1)&1),z[2]+((mask>>2)&1),z[3]+((mask>>3)&1),M,x,y);
            array<int,12> v;int j=0,e=0;
            for(int i=0;i<4;i++)for(int k=i+1;k<4;k++){
                int p=x[i]*y[k]-x[k]*y[i];v[j++]=p;v[j++]=-p;e=max(e,abs(p));
            }
            int m=0;for(int j=0;j<12;j++)if(v[j]==e)m|=1<<j;
            common&=m;es+=e;emin=min(emin,e);emax=max(emax,e);
        }
        bool exact=common!=0;
        for(int m=1;m<=K;m++)if((long long)den*m*emin<(long long)num*M*M&&(long long)den*m*emax>(long long)num*M*M)exact=false;
        if(exact||depth==L){
            ++leaves;I ans=0;
            for(int m=1;m<=K;m++)ans+=2*max((long long)0,(long long)num*16*M*M-(long long)den*m*es);
            return ans<< (6*(L-depth));
        }
    }else if(depth==L){++mixed;return 0;}
    I ans=0;
    for(int mask=0;mask<16;mask++){
        A zz;for(int i=0;i<4;i++)zz[i]=2*z[i]+((mask>>i)&1);
        ans+=visit(t,zz,depth+1);
    }
    return ans;
}
int main(int argc,char**argv){
    if(argc>1)L=atoi(argv[1]);if(argc>2)num=atoi(argv[2]);if(argc>3)den=atoi(argv[3]);
    if(L<1||L>9||num<=0||den<=0)return 2;
    I D=(I)den*16<<6*L;
    I total=0;int mult[4]={48,96,24,12};
    for(int t=0;t<4;t++){
        nodes=leaves=mixed=0;I v=visit(t,{0,0,0,0},0);total+=mult[t]*v;
        cout<<"class "<<t<<" numerator "<<dec(v)<<" denom "<<dec(D)<<" approx "<<(double)v/(double)D<<" nodes "<<nodes<<" leaves "<<leaves<<" mixed "<<mixed<<endl;
        if(t==2){cout<<"I_ind lower numerator "<<dec(total)<<" denom "<<dec(D)<<" approx "<<(double)total/(double)D<<endl;total=0;}
    }
    cout<<"I_parallel lower numerator "<<dec(total)<<" denom "<<dec(D)<<" approx "<<(double)total/(double)D<<endl;
}
