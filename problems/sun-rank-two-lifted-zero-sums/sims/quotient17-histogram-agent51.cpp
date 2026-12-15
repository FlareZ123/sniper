// Independent unlabeled p=17 quotient histogram exclusion, Agent 51.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
struct Layer{int fiber,n;};
struct State{int a,b,t,u;};
constexpr int SZ=18*17*18;
int key(int a,int b,int t){return (a*17+b)*18+t;}
vector<State> flatten(const array<int,SZ>& D){
    vector<State> v;
    for(int a=0;a<=17;++a)for(int b=0;b<=16;++b)for(int t=0;t<=17;++t){
        int u=D[key(a,b,t)]; if(u>=0)v.push_back({a,b,t,u});
    }
    return v;
}
vector<State> options(int n){
    vector<State> out;
    for(int a=0;a<=n;++a)for(int b=0;a+b<=n;++b)
      for(int r=0;r<=a;++r)for(int s=0;s<=b;++s){
        if((a==0)!=(r==0)||(b==0)!=(s==0))continue;
        if(a==1||b==1||(a>0&&r==a)||(b>0&&s==b))continue;
        out.push_back({min(16,r*(a-r)),min(16,s*(b-s)),r+s,n-a-b});
      }
    return out;
}
vector<State> local[20];
void build(){
    for(int n=1;n<=19;++n){
        vector<State> old={{0,0,0,0}};
        for(int l=0;l<3;++l){
            auto opts=options((n+2-l)/3);array<int,SZ> D;D.fill(-1);
            for(auto x:old)for(auto y:opts){
                int t=x.t+y.t;if(t>17)continue;
                int a=min(17,x.a+y.a),b=min(16,x.b+y.b),u=x.u+y.u;
                D[key(a,b,t)]=max(D[key(a,b,t)],u);
            }
            old=flatten(D);
        }
        local[n]=move(old);
    }
}
bool exact_certificate(const vector<int>& v){
    for(int z=8;z>=2;--z){
        int T=17-z;vector<State> old={{0,0,0,0}};
        for(int n:v){
            array<int,SZ> D;D.fill(-1);
            for(auto x:old)for(auto y:local[n]){
                int t=x.t+y.t;if(t>T)continue;
                int a=min(17,x.a+y.a),b=min(16,x.b+y.b);
                int u=min(16,x.u+min(z,y.u));
                if(a==17&&b==16&&u==16)return true;
                D[key(a,b,t)]=max(D[key(a,b,t)],u);
            }
            old=flatten(D);
        }
    }
    return false;
}
bool greedy(const vector<int>& v,int mode,int flip){
    vector<Layer> L;
    for(int i=0;i<(int)v.size();++i)for(int l=0;l<3;++l)
        if(int n=(v[i]+2-l)/3;n>0)L.push_back({i,n});
    int used=0;
    for(int side=0;side<2;++side){
        int need=(side^flip)?16:17;
        while(need>0){
            int best=-1,br=0,bs=0,be=0,score=-1000000;
            for(int i=0;i<(int)L.size();++i)for(int r=1;r<L[i].n;++r){
                int e=min({need,16,r*(L[i].n-r)}),s=r+(e+r-1)/r;
                if(s>L[i].n||used+r>17)continue;
                int w=mode==0?100*(e/r)-10*r-s:mode==1?100*e-30*r-s:100*e-5*r-s;
                if(w>score){best=i;br=r;bs=s;be=e;score=w;}
            }
            if(best<0)return false;
            assert(bs<=L[best].n && br*(bs-br)>=be);
            L[best].n-=bs;need-=be;used+=br;
        }
    }
    vector<int> rem(v.size(),0);for(auto l:L)rem[l.fiber]+=l.n;
    int z=17-used,c=0;for(int n:rem)c+=min(z,n);return c>=16;
}
bool parallel_ok(const vector<int>& v){
    vector<int>s={2},t={3};for(int m:v){s.push_back((m+2)/3);t.push_back(m-m/3);}
    for(int i=0;i<(int)s.size();++i){
        for(int j=0;j<(int)s.size();++j)if(i!=j&&t[i]+s[j]>19)return false;
        for(int j=i+1;j<(int)s.size();++j)for(int h=j+1;h<(int)s.size();++h)
            if(s[i]+s[j]+s[h]>19)return false;
    }
    return true;
}
struct Census{
    int trunc;
    long long total=0,admissible=0,g=0,d=0,fail=0;
    vector<int> v;
    void rec(int left,int cap,int c2,int ck){
        if(left==0){
            ++total;if(!parallel_ok(v))return;++admissible;
            for(int m=0;m<3;++m)for(int f=0;f<2;++f)if(greedy(v,m,f)){++g;return;}
            if(exact_certificate(v)){++d;return;}
            ++fail;cout<<"SURVIVOR";for(int n:v)cout<<" "<<n;cout<<'\n';return;
        }
        if(v.size()==16)return;
        for(int m=min(cap,left);m>=1;--m){
            int a=c2+min(m,2),b=ck+min(m,trunc);
            if(a>19||b>32)continue;
            if(left-m>(15-(int)v.size())*m)continue;
            v.push_back(m);rec(left-m,m,a,b);v.pop_back();
        }
    }
};
int main(){
    build();
    // Row mass, even scalar truncation, total, admissible, greedy, exact, failures.
    const long long expect[][7]={{65,6,6368,5749,5740,9,0},
      {77,4,136156,129282,129262,20,0},{78,4,134756,127361,127349,12,0},
      {76,4,137159,130800,130763,37,0}};
    for(auto &e:expect){
        Census c;c.trunc=e[1];c.rec(e[0],19,0,0);
        cout<<"mass="<<e[0]<<" trunc="<<e[1]<<" total="<<c.total
            <<" admissible="<<c.admissible<<" greedy="<<c.g<<" exact="<<c.d
            <<" survivors="<<c.fail<<endl;
        if(c.total!=e[2]||c.admissible!=e[3]||c.g!=e[4]||c.d!=e[5]||c.fail!=e[6])return 1;
    }
    return 0;
}
