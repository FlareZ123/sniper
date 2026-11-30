// Exact row-profile and coupled-tail DPs for square rook rank certificates.
// C++20. Mode 'row n extra' or 'pair n lambda_den maxloss'.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <set>
#include <string>
#include <vector>
using namespace std;
constexpr int NEG=-1000000;
int n,b,T,span,W; vector<int> lim,dp,mlim;
long long opt_states=0,shape_states=0,pair_states=0;
int ceildiv(int x,int y){return x>=0?(x+y-1)/y:x/y;}
int idx(int i,int last,int tail){return (i*(2*n+1)+last+n)*W+tail+span;}
int balanced(int b,int T){int v=0;for(int i=0;i<n;++i)v+=max(0,T-i+(i>=n-b));return v;}
// All normalized rows have entries in [-n,n]. Descending prefix sum
// inequalities and total sum give these next-entry bounds.
int opt(int i,int last,int tail){
    if(i==n)return tail==b?0:NEG;
    if(last< -n)return NEG;
    int &z=dp[idx(i,last,tail)];if(z!=NEG-1)return z;
    ++opt_states;z=NEG;
    int r=n-i,lo=max(-n,ceildiv(b-tail,r)),hi=min({last,lim[i+1]-tail,b-tail+n*(r-1)});
    for(int x=lo;x<=hi;++x)z=max(z,max(0,x-(n-1-i)+T)+opt(i+1,x,tail+x));
    return z;
}
struct ShapeState{int i,last,tail,k,s,stotal,minimum,oldmin;auto operator<=>(const ShapeState&)const=default;};
set<ShapeState> shape_seen;set<array<int,4>> shapes;
// Traverse optimal paths only. A recorded suffix ends at the last positive
// position encountered in descending order; it includes every positive cell.
void visit(ShapeState S){
    if(!shape_seen.insert(S).second)return;++shape_states;
    auto [i,last,tail,k,s,stotal,minimum,oldmin]=S;
    if(i==n){shapes.insert({k,s,stotal,oldmin});return;}
    int r=n-i,lo=max(-n,ceildiv(b-tail,r)),hi=min({last,lim[i+1]-tail,b-tail+n*(r-1)}),v=opt(i,last,tail);
    for(int x=lo;x<=hi;++x){int residual=x-(n-1-i)+T;if(max(0,residual)+opt(i+1,x,tail+x)!=v)continue;
        int m=min(minimum,residual);ShapeState R={i+1,x,tail+x,k,s,stotal,m,oldmin};
        if(residual>0){R.k++;R.s=i+1;R.stotal=tail+x;R.oldmin=m;}visit(R);
    }
}
int s,k,slack,target;
struct PairState{int i,last,tail,Q,z,f;auto operator<=>(const PairState&)const=default;};
set<PairState> failed;
// Existence of a receiver row at exact score target and a size-s matched
// subset with <=s-k negative positions in the best ordering of equal values.
// Process entire equal-value groups. Incrementing q entries in one group
// places them first in its modified descending group; groups never overtake.
bool poss(PairState S){
    auto [i,last,tail,Q,z,f]=S;
    if(i==n)return tail==b&&Q==s&&z<=s-k&&f==target;
    if(last< -n||f>target||Q>s||Q+n-i<s||z>s-k||f+opt(i,last,tail)<target)return false;
    if(!failed.insert(S).second)return false;++pair_states;
    int r=n-i,lo=max(-n,ceildiv(b-tail,r)),hi=min({last,lim[i+1]-tail,b-tail+n*(r-1)});
    for(int v=lo;v<=hi;++v){int cost=0,neg=0;
        for(int c=1;c<=r;++c){int j=i+c,P=tail+c*v,res=v-(n-j)+T;
            if(P>lim[j])break;cost+=max(0,res);neg+=res<0;if(f+cost>target)break;
            if(j==n&&P!=b)continue;if(j<n&&(b-P>(n-j)*(v-1)||b-P< -n*(n-j)))continue;
            if(f+cost+opt(j,v-1,P)<target)continue;
            for(int q=max(0,s-Q-(n-j));q<=min(c,s-Q);++q){int zz=z+min(q,neg);if(zz>s-k)continue;bool ok=true;
                for(int u=1;u<=c;++u)if(tail+u*v+Q+min(u,q)>mlim[i+u]){ok=false;break;}
                if(ok&&poss({j,v-1,P,Q+q,zz,f+cost}))return true;
            }
        }
    }return false;
}
int main(int argc,char**argv){
    assert(argc>=4);string mode=argv[1];n=atoi(argv[2]);span=n*n;W=2*span+1;
    lim.resize(n+1);mlim.resize(n+1);dp.resize((n+1)*(2*n+1)*W);
    if(mode=="row"){
        int extra=atoi(argv[3]);assert(extra>=0&&extra<n+1);
        for(T=1;T<n;++T)for(b=0;b<n;++b){
            for(int j=0;j<=n;++j)lim[j]=(2*j*b+(2*n-1)*j*(n-j)+extra)/(2*n);
            fill(dp.begin(),dp.end(),NEG-1);int v=opt(0,n,0),B=balanced(b,T);assert(v>=B);
            if(v==B)continue;shape_seen.clear();shapes.clear();visit({0,n,0,0,0,0,2*n,2*n});
            cout<<(T-1)*n+b<<' '<<v-B<<' '<<shapes.size();for(auto u:shapes)for(int x:u)cout<<' '<<x;cout<<'\n';
        }
        cerr<<"row opt states "<<opt_states<<", shape states "<<shape_states<<'\n';
    }else{
        assert(mode=="pair"&&argc==5);int den=atoi(argv[3]),maxloss=atoi(argv[4]);assert(den>0&&maxloss>=0);
        int w;while(cin>>w>>k>>s>>slack){T=w/n+1;b=w%n;assert(w>=0&&T<n&&0<k&&k<=s&&s<=n);
            for(int j=0;j<=n;++j){
                lim[j]=(2*j*b+(2*n-1)*j*(n-j)+(n-1)*j*(n-j)/den)/(2*n);
                mlim[j]=(2*j*(b+s)+(2*n-1)*j*(n-j)+slack+(n-1)*(j*(n-j)+s*(n-s))/den)/(2*n);
            }
            fill(dp.begin(),dp.end(),NEG-1);int v=opt(0,n,0);cout<<w<<' '<<k<<' '<<s<<' '<<slack<<' '<<v;
            for(int loss=0;loss<=maxloss;++loss){target=v-loss;failed.clear();cout<<' '<<poss({0,n,0,0,0,0});}cout<<'\n';
        }cerr<<"pair opt states "<<opt_states<<", feasibility states "<<pair_states<<'\n';
    }
}
