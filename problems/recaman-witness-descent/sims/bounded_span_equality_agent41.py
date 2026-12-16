#!/usr/bin/env python3
"""Append Agent41's exact tight-edge product test to Agent46's pinned checker."""
from hashlib import sha1
from pathlib import Path
src = Path(__file__).with_name("bounded_span_compact_agent46.cpp").read_bytes()
assert sha1(b"blob "+str(len(src)).encode()+b"\0"+src).hexdigest() == "ad3abe42666e4c8f6600f22e581d0cd6fbe1e1d8"
base=src.decode().rstrip()
assert base.endswith("}")
print(base[:-1])
print(r"""
    // Agent41: test the entire tight-edge language, not just finite words.
    assert(K<=17);
    auto grammar=[](int g,int c){
        if(g==0)return c>=3?0:c==0?1:3;
        if(g==1)return c==4?2:3;
        if(g==2)return c>=3?0:3;
        return 3;
    };
    vector<uint8_t> seen(N,0);deque<Q> bfs;
    seen[0]=1;bfs.push_back(0);
    Q counts[4]={1,0,0,0},term[4]={0,0,0,0};Q edges=0;
    while(!bfs.empty()){
        Q key=bfs.front();bfs.pop_front();U v=key>>2;int g=key&3;
        // A tight root path has total reward P(v)-P(root).
        if(p[v]==p[0]){
            ++term[g];
            if(g!=0){cerr<<"FAIL non-grammar equality at node="<<v<<" g="<<g<<"\n";return 1;}
        }
        for(int c=0;c<=cap;++c){
            U u=go(v,c);int w=reward(v,c);
            if(int(p[u])!=int(p[v])+w)continue;
            ++edges;int h=grammar(g,c);
            if(seen[u]&(1<<h))continue;
            seen[u]|=1<<h;++counts[h];bfs.push_back((Q(u)<<2)|h);
        }
    }
    cout<<"PASS equality K="<<K<<" P(root)="<<int(p[0])
        <<" reachable="<<counts[0]<<","<<counts[1]<<","<<counts[2]<<","<<counts[3]
        <<" terminal="<<term[0]<<","<<term[1]<<","<<term[2]<<","<<term[3]
        <<" tight_edges="<<edges<<endl;
}
""")
