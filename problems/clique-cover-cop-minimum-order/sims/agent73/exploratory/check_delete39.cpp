#define COP_KERNEL_NO_MAIN
#include "cop_kernel_search.cpp"
int main() {
    const int m=13;
    const vector<int> D={0,1,4,6};
    G g; g.nb.resize(39);
    for(int v=0;v<39;v++) {
        g.nb[v]=((U(1)<<m)-1)<<(m*(v/m));
        g.label.push_back(v); g.part.push_back(v/m);
    }
    for(int i=0;i<3;i++)for(int x=0;x<m;x++)for(int d:D) {
        int v=i*m+x, w=((i+1)%3)*m+(x+d)%m;
        g.nb[v]|=U(1)<<w;g.nb[w]|=U(1)<<v;
    }
    if(!kernel(g).three)throw runtime_error("base must be three-cop");
    vector<int> survives;
    for(int v=0;v<39;v++) {
        G h=erase_vertex(g,v);
        if(kernel(h).three) {
            survives.push_back(v);
            save(h,"cyclic-delete-38-"+to_string(v)+".json");
        }
    }
    cout<<"{\"order\":39,\"vertices_deleted\":39,\"three_cop_deletions\":[";
    for(int i=0;i<(int)survives.size();i++){if(i)cout<<",";cout<<survives[i];}
    cout<<"]}"<<endl;
}
