// C++17, exact independent diagnostic. g++ -O3 -std=c++17 file.cpp -o check && ./check
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <queue>
#include <set>
#include <vector>
using namespace std;
using I = long long;
int exact_rank(vector<vector<I>> a, int cols) {
    int r=0;
    for(int j=0;j<cols && r<(int)a.size();++j){
        int p=r; while(p<(int)a.size() && !a[p][j]) ++p;
        if(p==(int)a.size()) continue;
        swap(a[p],a[r]);
        for(int i=r+1;i<(int)a.size();++i) if(a[i][j]) {
            I g=gcd(abs(a[r][j]),abs(a[i][j])), u=a[r][j]/g,v=a[i][j]/g;
            I h=0;
            for(int k=j;k<cols;++k){a[i][k]=u*a[i][k]-v*a[r][k];h=gcd(h,abs(a[i][k]));}
            if(h>1)for(int k=j;k<cols;++k)a[i][k]/=h;
        }
        ++r;
    }
    return r;
}
vector<pair<int,int>> arcs(int n){vector<pair<int,int>> a;for(int u=0;u<n;++u)for(int v=0;v<n;++v)if(u!=v)a.push_back({u,v});return a;}
vector<int> cuts(int n,const vector<pair<int,int>>& a){vector<int> c;for(int s=1;s<(1<<n)-1;++s){int mask=0;for(int e=0;e<(int)a.size();++e)if((s>>a[e].first&1)&&!(s>>a[e].second&1))mask|=1<<e;c.push_back(mask);}return c;}
int sum_on(int mask,const vector<int>& x){int s=0;for(int i=0;i<(int)x.size();++i)if(mask>>i&1)s+=x[i];return s;}
bool pair_criterion(const vector<int>& x,const vector<int>& tight){
    int d=x.size();vector<vector<int>> adj(d);vector<bool> pinned(d);
    for(int cut:tight){vector<int> pos;for(int j=0;j<d;++j)if(x[j]&&(cut>>j&1))pos.push_back(j);
        if(pos.size()==1){assert(x[pos[0]]==2);pinned[pos[0]]=true;}
        else{assert(pos.size()==2&&x[pos[0]]==1&&x[pos[1]]==1);adj[pos[0]].push_back(pos[1]);adj[pos[1]].push_back(pos[0]);}}
    vector<int> color(d,-1);
    for(int j=0;j<d;++j){if(x[j]==2&&!pinned[j])return false;if(x[j]!=1||color[j]!=-1)continue;
        bool odd=false;queue<int> q;q.push(j);color[j]=0;while(!q.empty()){int u=q.front();q.pop();for(int v:adj[u]){if(color[v]==-1){color[v]=1-color[u];q.push(v);}else if(color[v]==color[u])odd=true;}}
        if(!odd)return false;
    }return true;
}
int face_rank(const vector<int>& masks,int d){if(masks.empty())return -1;vector<vector<I>> a;int o=masks[0];for(int m:masks){vector<I> row(d);for(int j=0;j<d;++j)row[j]=(m>>j&1)-(o>>j&1);a.push_back(row);}return exact_rank(a,d);}
int main(){for(int n=2;n<=4;++n){auto a=arcs(n);auto c=cuts(n,a);int d=a.size(),end=1;for(int j=0;j<d;++j)end*=3;vector<int> nonstrong;for(int m=0;m<(1<<d);++m)if(any_of(c.begin(),c.end(),[&](int cut){return !(m&cut);}))nonstrong.push_back(m);
    int feasible=0,verts=0,integral=0,fractional=0,allhalf=0,minimum=0,minimumfractional=0,fullfacets=0,signchecks=0;
    for(int code=0;code<end;++code){int t=code;vector<int> x(d),support,tight;for(int j=0;j<d;++j){x[j]=t%3;t/=3;if(x[j])support.push_back(j);}bool ok=true;for(int cut:c){int s=sum_on(cut,x);if(s<2){ok=false;break;}if(s==2)tight.push_back(cut);}if(!ok)continue;++feasible;
        vector<vector<I>> rows;for(int cut:tight){vector<I> row;for(int j:support)row.push_back(cut>>j&1);rows.push_back(row);}bool v=exact_rank(rows,support.size())==(int)support.size();assert(v==pair_criterion(x,tight));if(!v)continue;++verts;
        int h=count(x.begin(),x.end(),1),u=count(x.begin(),x.end(),2),W=h+2*u;if(h)++fractional;else ++integral;if(h&&!u)++allhalf;if(W==2*n){++minimum;if(h)++minimumfractional;}
        vector<int> eq;for(int m:nonstrong)if(sum_on(m,x)==W-2)eq.push_back(m);assert(face_rank(eq,d)==d-1);++fullfacets;
        // Independent exhaustive deterministic single-output correlation test at n=2,3.
        if(n<=3){vector<int> admissible;for(int p=0;p<(1<<(2*d));++p){int signal=0;for(int e=0;e<d;++e)if(((p>>e)^(p>>(d+e)))&1)signal|=1<<e;if(any_of(c.begin(),c.end(),[&](int cut){return !(signal&cut);}))admissible.push_back(p);}for(int s=0;s<(1<<(int)support.size());++s){vector<int> E;for(int p:admissible){int score=0;for(int j=0;j<(int)support.size();++j){int e=support[j],sgn=(s>>j&1)?1:-1;score+=sgn*x[e]*((p>>e&1)-(p>>(d+e)&1));}assert(score<=W-2);if(score==W-2)E.push_back(p);}assert(face_rank(E,2*d)==2*d-1);++signchecks;}}
    }
    cout<<"n="<<n<<" ternary="<<end<<" nonstrong="<<nonstrong.size()<<" feasible="<<feasible<<" vertices="<<verts<<" integral="<<integral<<" fractional="<<fractional<<" allhalf="<<allhalf<<" W=n="<<minimum<<" W=n_fractional="<<minimumfractional<<" Q_facet_rank_checks="<<fullfacets<<" P_signed_facet_rank_checks="<<signchecks<<" PASS\n";
}}
