// Exact eccentricities in a graph, one source per automorphism orbit.
// Input: N R, then N lines of adjacency (degree followed by neighbors),
// then R lines (root, orbit size). Compile: g++ -O3 -fopenmp -std=c++17.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
int main() {
    ios::sync_with_stdio(false); cin.tie(nullptr);
    int n, r; cin >> n >> r;
    vector<int> off(n+1), edge;
    for(int i=0;i<n;i++) {
        int d; cin >> d; off[i]=edge.size();
        while(d--) { int v; cin >> v; assert(v>=0 && v<n); edge.push_back(v); }
    }
    off[n]=edge.size();
    vector<int> root(r), weight(r), ecc(r), far(r), far_count(r);
    for(int i=0;i<r;i++) cin >> root[i] >> weight[i];
    #pragma omp parallel
    {
        vector<int> dist(n), q(n);
        #pragma omp for schedule(dynamic,8)
        for(int i=0;i<r;i++) {
            fill(dist.begin(),dist.end(),-1);
            int head=0, tail=1; q[0]=root[i]; dist[root[i]]=0;
            while(head<tail) {
                int u=q[head++], nd=dist[u]+1;
                for(int j=off[u];j<off[u+1];j++) {
                    int v=edge[j];
                    if(dist[v]<0) {dist[v]=nd; q[tail++]=v;}
                }
            }
            assert(tail==n);
            ecc[i]=dist[q[n-1]]; far[i]=q[n-1];
            int count=0;
            for(int j=n-1;j>=0 && dist[q[j]]==ecc[i];j--) count++;
            far_count[i]=count;
        }
    }
    int best=*max_element(ecc.begin(),ecc.end());
    map<int,int> hist; long long pairs=0;
    for(int i=0;i<r;i++) {hist[ecc[i]]+=weight[i]; if(ecc[i]==best) pairs+=(long long)weight[i]*far_count[i];}
    cout << "source orbits " << r << '\n';
    cout << "eccentricity histogram"; for(auto [e,c]:hist) cout << " (" << e << ',' << c << ')'; cout << '\n';
    cout << "diameter " << best << '\n';
    assert(pairs%2==0); cout << "unordered diameter pairs " << pairs/2 << '\n';
    for(int i=0;i<r;i++) if(ecc[i]==best) {cout << "witness vertex IDs " << root[i] << ' ' << far[i] << '\n'; break;}
}
